local LrView = import 'LrView'
local LrDialogs = import 'LrDialogs'
local LrPathUtils = import 'LrPathUtils'
local LrFileUtils = import 'LrFileUtils'

local provider = {}

provider.hideSections = { 'exportLocation', 'fileNaming' }
provider.canExportVideo = false
provider.supportedFileFormats = { 'JPEG' }

function provider.sectionsForTopOfDialog( f, props )
    props.clientName = props.clientName or 'Klient'
    props.outputRoot = props.outputRoot or LrPathUtils.getStandardFilePath('pictures')
    props.makeHtml = (props.makeHtml ~= false)
    props.logoPath = props.logoPath or ''
    props.showAssistantFooter = (props.showAssistantFooter ~= false)

    local bind = LrView.bind
    return {
        {
            title = 'Client Proofing Helper',
            f:row {
                f:static_text{ title='Nazwa klienta:' },
                f:edit_field{ value = bind 'clientName', width_in_chars = 30 },
            },
            f:row {
                f:static_text{ title = 'Folder wyjściowy (główny):' },
                f:edit_field{ value = bind 'outputRoot', width_in_chars = 45 },
                f:push_button{
                    title = 'Wybierz…',
                    action = function()
                        local res = LrDialogs.runOpenPanel{
                            title = 'Wybierz folder wyjściowy',
                            prompt = 'Wybierz',
                            canChooseFiles = false,
                            canChooseDirectories = true,
                            allowsMultipleSelection = false,
                        }
                        if res and #res > 0 then props.outputRoot = res[1] end
                    end
                },
            },
            f:row {
                f:checkbox{ title = 'Generuj galerię HTML (index.html)', value = bind 'makeHtml' },
            },
            f:spacer{ height = 6 },
            f:row {
                f:static_text{ title='Logo fotografa (PNG, opcjonalnie):' },
                f:edit_field{ value = bind 'logoPath', width_in_chars = 45 },
                f:push_button{
                    title = 'Wybierz PNG…',
                    action = function()
                        local res = LrDialogs.runOpenPanel{
                            title = 'Wybierz logo (PNG)',
                            canChooseFiles = true, canChooseDirectories = false,
                            allowsMultipleSelection = false,
                            fileTypes = { 'png', 'PNG' },
                        }
                        if res and #res > 0 then props.logoPath = res[1] end
                    end
                },
            },
            f:row {
                f:checkbox{
                    title = 'Pokaż stopkę FotoAsystent (logo + informacje o wtyczce)',
                    value = bind 'showAssistantFooter'
                },
            },
            f:spacer{ height = 6 },
            f:static_text{
                title = 'Uwaga: wtyczka wymusza nazewnictwo plików: <NazwaKlienta>_NNN.jpg — LR nie zmieni tego nazewnictwa.'
            },
        }
    }
end

local function writeFile(path, content)
    LrFileUtils.createAllDirectories( LrPathUtils.parent( path ) )
    local f = assert(io.open(path, 'wb'))
    f:write(content)
    f:close()
end

local function copyFile(src, dst)
    LrFileUtils.createAllDirectories( LrPathUtils.parent( dst ) )
    LrFileUtils.copy( src, dst )
end

function provider.processRenderedPhotos( functionContext, exportContext )
    local props = exportContext.propertyTable
    if not props.clientName or props.clientName == '' then
        LrDialogs.message('Client Proofing Helper', 'Podaj nazwę klienta.', 'warning')
        return
    end

    local clientFolder = LrPathUtils.child( props.outputRoot, props.clientName )
    local imagesFolder = LrPathUtils.child( clientFolder, 'images' )
    LrFileUtils.createAllDirectories( imagesFolder )

    local session = exportContext.exportSession
    local total = (session and session:countRenditions()) or 0
    local progress = exportContext:configureProgress{ title = 'Eksport zdjęć…' }
    local done = 0

    local exported = {}
    local manifestRows = { 'seq,new_filename,original_filename,original_uuid,original_path' }

    for i, rendition in exportContext:renditions{ stopIfCanceled = true } do
        local photo = rendition.photo
        local origName = (photo and photo:getFormattedMetadata('fileName')) or ''
        local origUUID = (photo and photo:getRawMetadata('uuid')) or ''
        local origPath = (photo and photo:getRawMetadata('path')) or ''

        local success, path = rendition:waitForRender()
        if success and path then
            local ext = (LrPathUtils.extension( path ) or 'jpg'):lower()
            local filename = string.format('%s_%03d.%s', props.clientName, #exported + 1, ext)
            local dest = LrPathUtils.child( imagesFolder, filename )
            if not LrFileUtils.move( path, dest ) then
                LrFileUtils.copy( path, dest )
                LrFileUtils.delete( path )
            end
            table.insert(exported, { filename = filename, relPath = 'images/' .. filename, origName = origName })
            local function q(s) s = tostring(s or '') s = s:gsub('"','""'); return '"'..s..'"' end
            table.insert(manifestRows, table.concat({ #exported, q(filename), q(origName), q(origUUID), q(origPath) }, ','))
        end
        done = done + 1
        if total > 0 then progress:setPortionComplete(done, total) end
    end

    writeFile( LrPathUtils.child( clientFolder, 'selections.csv' ), 'index,filename,client_note\n' )
    writeFile( LrPathUtils.child( clientFolder, 'manifest.csv' ), table.concat(manifestRows, '\n') )

    local asstRel = 'assets/fotoasystent.png'
    local asstSrc = _PLUGIN.path .. '/assets/fotoasystent.png'
    local asstDst = LrPathUtils.child( clientFolder, asstRel )
    copyFile( asstSrc, asstDst )

    local logoRel = ''
    if props.logoPath and props.logoPath ~= '' and LrFileUtils.exists(props.logoPath) then
        local logoDstDir = LrPathUtils.child( clientFolder, 'assets' )
        LrFileUtils.createAllDirectories( logoDstDir )
        local dst = LrPathUtils.child( logoDstDir, 'logo.png' )
        copyFile( props.logoPath, dst )
        logoRel = 'assets/logo.png'
    end

    if props.makeHtml then
        local headerLogo = ''
        if logoRel ~= '' then
            headerLogo = '<div class="logoWrap"><img src="'..logoRel..'" alt="logo" /></div>'
        end

        local items = {}
        for i, p in ipairs(exported) do
            items[#items+1] = string.format([=[
  <figure data-index="%d" data-filename="%s" data-original="%s">
    <label class="check"><input type="checkbox" class="sel"><span></span></label>
    <a href="%s" target="_blank" rel="noopener">
      <img src="%s" alt="%s">
    </a>
    <figcaption>%03d — %s</figcaption>
    <textarea class="note" placeholder="Notatka klienta (opcjonalnie)"></textarea>
  </figure>]=], i, p.filename, p.origName or '', p.relPath, p.relPath, p.filename, i, p.filename)
        end

        local footer = [=[<footer>
  <div class="fa">
    <img src="assets/fotoasystent.png" alt="FotoAsystent" />
    <div>Wygenerowano przez <strong>Client Proofing Helper</strong> — fotoasystent.pl</div>
  </div>
</footer>]=]

        local html = [=[<!doctype html>
<html lang="pl">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>]=]..props.clientName..[=[ — Proofing</title>
<style>
*{box-sizing:border-box}body{margin:0;font-family:system-ui,-apple-system,Segoe UI,Roboto,Arial,sans-serif;background:#fafafa;color:#111}
header,footer{padding:16px 20px;background:#fff;border-bottom:1px solid #eee}
h1{margin:0 0 8px;font-size:20px}
.logoWrap img{max-height:64px}
.toolbar{display:flex;gap:8px;flex-wrap:wrap;margin-top:8px}
button{padding:8px 12px;border:1px solid #ddd;border-radius:8px;background:#fff;cursor:pointer}
.grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:16px;padding:20px}
figure{position:relative;margin:0;background:#fff;border:1px solid #eee;border-radius:8px;overflow:hidden}
figure img{display:block;width:100%;height:auto}
figcaption{font-size:13px;padding:8px 10px;color:#444;border-top:1px solid #f0f0f0}
.check{position:absolute;top:8px;left:8px;background:rgba(255,255,255,.85);border-radius:6px;padding:4px 6px;display:flex;align-items:center;gap:6px}
.check input{width:18px;height:18px}
.note{width:100%;min-height:48px;border:0;border-top:1px solid #f0f0f0;padding:8px 10px;resize:vertical;font:inherit}
footer{border-top:1px solid #eee;display:flex;align-items:center;gap:10px}
footer .fa{display:flex;align-items:center;gap:10px}
footer img{height:22px}
</style>
</head>
<body>
<header>]=]..headerLogo..[=[
  <h1>]=]..props.clientName..[=[ — Proofing</h1>
  <div class="toolbar">
    <button id="finalize">Zatwierdź wybory i wygeneruj pliki</button>
    <button id="selectAll">Zaznacz wszystko</button>
    <button id="clearAll">Wyczyść zaznaczenia</button>
  </div>
  <p>Zaznacz zdjęcia (checkbox). Dodaj notatki (opcjonalnie). Kliknij „Zatwierdź wybory i wygeneruj pliki”, aby pobrać dwa pliki TXT.</p>
</header>
<main class="grid">]=]..table.concat(items,"\n")..[=[</main>
]=]..footer..[=[
<script>
const figs=[...document.querySelectorAll('figure')];
document.getElementById('selectAll').onclick=()=>figs.forEach(f=>f.querySelector('.sel').checked=true);
document.getElementById('clearAll').onclick=()=>figs.forEach(f=>f.querySelector('.sel').checked=false);

function download(filename, text){
  const blob=new Blob([text],{type:'text/plain'});
  const a=document.createElement('a');
  a.href=URL.createObjectURL(blob);
  a.download=filename;
  a.click();
  URL.revokeObjectURL(a.href);
}

document.getElementById('finalize').onclick=()=>{
  const originals=[], comments=[];
  figs.forEach(f=>{
    if(f.querySelector('.sel').checked){
      const orig=f.dataset.original || '';
      const base = orig.replace(/\.[^.]+$/, '');
      const note=(f.querySelector('.note').value||'').replace(/\r?\n/g,' ').trim();
      if(base){
        originals.push(base);
        comments.push(base + ' — ' + note);
      }
    }
  });
  if(originals.length===0){
    alert('Nie wybrano żadnych zdjęć.');
    return;
  }
  download('wybory_oryginalne_nazwy.txt', originals.join(' ') + '\n');
  download('wybory_komentarze.txt', comments.join('\n') + '\n');
};
</script>
</body>
</html>]=]
        writeFile( LrPathUtils.child( clientFolder, 'index.html' ), html )
    end

    LrDialogs.message('Client Proofing Helper', string.format('Wyeksportowano %d zdjęć do "%s".', #exported, clientFolder), 'info')
end

return provider
