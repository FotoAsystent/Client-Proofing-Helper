local LrPathUtils = import 'LrPathUtils'
local function log(msg)
    local pictures = LrPathUtils.getStandardFilePath('pictures') or '.'
    local path = LrPathUtils.child(pictures, 'ClientProofingHelper_debug.log')
    local ok, f = pcall(io.open, path, 'a')
    if ok and f then
        f:write(os.date('%Y-%m-%d %H:%M:%S '), '[INIT] ', tostring(msg), '\n')
        f:close()
    end
end
log('Plugin zainicjalizowany (v0.4.0 public)')
