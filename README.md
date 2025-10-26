# 🧩 Client Proofing Helper  
### Darmowa wtyczka do Adobe Lightroom Classic  
by [FotoAsystent.pl](https://fotoasystent.pl)

---

## 📸 Opis

**Client Proofing Helper** to darmowa wtyczka do **Adobe Lightroom Classic**, która tworzy interaktywną galerię HTML do wyboru zdjęć przez klienta.  
Klient może zaznaczać ulubione zdjęcia, dodawać komentarze i pobierać pliki TXT z wyborem — gotowe do ponownego importu w Lightroomie.  
Całość działa lokalnie, bez chmury i bez konieczności logowania.

---

## ✨ Funkcje

- 📁 Jednoklikowy eksport galerii proofingowej (HTML + miniatury)  
- 📝 Możliwość dodawania komentarzy do zdjęć  
- 💾 Generuje pliki TXT:
  - `wybory_oryginalne_nazwy.txt` — jedna linia z nazwami plików (bez rozszerzeń)  
  - `wybory_komentarze.txt` — lista nazw i komentarzy  
- 🎨 Obsługa logo fotografa + stopka FotoAsystent  
- 🔒 Działa w 100% lokalnie — bez przesyłania danych  
- 🇵🇱 Interfejs i komunikaty w języku polskim  

---

## 🧰 Instalacja

1. Pobierz lub sklonuj repozytorium.  
2. Skopiuj folder `ClientProofingHelper_v0.4.0_public.lrplugin` do:
C:\Users<nazwa_użytkownika>\AppData\Roaming\Adobe\Lightroom\Modules\
lub innego dowolnego miejsca.  
3. W Lightroom Classic:
- Otwórz **Plik → Menedżer wtyczek…**
- Kliknij **Dodaj** i wskaż folder `.lrplugin`
- Upewnij się, że wtyczka jest **aktywna**

---

## 🚀 Użycie

1. Zaznacz zdjęcia → **Plik → Eksportuj…**  
2. W sekcji **Client Proofing Helper** wybierz:
- nazwę klienta  
- folder wyjściowy  
- (opcjonalnie) logo fotografa PNG  
3. Kliknij **Eksportuj**  
4. W folderze eksportu znajdziesz:
/images/ — wyeksportowane zdjęcia
index.html — galeria proofingowa
manifest.csv
selections.csv
5. Wyślij klientowi folder z `index.html` i `/images/`  
Klient może otworzyć galerię w przeglądarce, zaznaczyć zdjęcia i pobrać pliki TXT z wyborem.

---

## 🧩 Workflow w Lightroomie

Aby zaimportować wybory klienta:
1. Otwórz plik `wybory_oryginalne_nazwy.txt`  
2. Skopiuj całą zawartość (jedna linia nazw)  
3. W module **Biblioteka** → włącz filtr (`\`)  
4. Ustaw **Tekst → Nazwa pliku → zawiera → [wklej listę]**  
5. Lightroom automatycznie znajdzie wybrane zdjęcia — możesz oznaczyć je np. zieloną etykietą (`6`)

---

## 📂 Struktura folderu

ClientProofingHelper_v0.4.0_public.lrplugin/
├─ Info.lua
├─ ClientProofingExportProvider.lua
├─ Init.lua
├─ assets/fotoasystent.png
├─ README_PL.txt
└─ LICENSE.txt

---

## 🧡 O projekcie

**Client Proofing Helper** to część inicjatywy **[FotoAsystent.pl](https://fotoasystent.pl)** —  
bezpłatnej platformy z narzędziami, checklistami i dokumentami dla fotografów.  
Pomagamy fotografom pracować **mądrzej, nie ciężej.**

📧 Kontakt: [andrzej@andrzejkotas.pl](mailto:andrzej@andrzejkotas.pl)  
📷 Instagram: [@andrzejkotasphoto](https://instagram.com/andrzejkotasphoto)

---

## 📜 Licencja

© 2025 [Andrzej Kotas / FotoAsystent.pl](https://fotoasystent.pl)  
Niniejszy projekt jest udostępniany **bezpłatnie** do użytku prywatnego i komercyjnego,  
z zachowaniem informacji o autorze i linku do projektu.  
Nie jest to projekt open-source w rozumieniu licencji MIT / GPL.  
Pełny tekst licencji znajdziesz w pliku [`LICENSE.txt`](LICENSE.txt).

---

## 🏷️ Tagi

`lightroom` · `lightroom-plugin` · `fotoasystent` · `client-proofing` · `proofing-gallery` ·  
`photography` · `photo-selection` · `workflow` · `creative-tools` · `photography-workflow`
