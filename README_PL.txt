===========================================
Client Proofing Helper v0.4.0 (public)
===========================================

Wtyczka do Adobe Lightroom Classic, która automatycznie tworzy
galerię HTML z miniaturami zdjęć (proofing dla klienta) oraz dwa pliki
tekstowe zawierające wybory klienta i jego komentarze.

Autor: Andrzej Kotas / FotoAsystent.pl
Wersja: 0.4.0 public
Data: 2025-10-26
-------------------------------------------

🔧 INSTALACJA

1. Rozpakuj folder „ClientProofingHelper_v0.4.0_public.lrplugin”.
2. Skopiuj go np. do:
   C:\Users\[nazwa_użytkownika]\AppData\Roaming\Adobe\Lightroom\Modules\
3. W Lightroom Classic otwórz:
   Plik → Menedżer wtyczek… (File → Plug-in Manager…)
4. Kliknij „Dodaj” i wskaż folder kończący się na „.lrplugin”.
5. Upewnij się, że wtyczka jest aktywna. W razie potrzeby kliknij „Wczytaj ponownie”.

-------------------------------------------

💡 UŻYCIE

1. Zaznacz zdjęcia i wybierz Plik → Eksportuj… (Ctrl+Shift+E).
2. W polu „Eksportuj do:” zostaw „Twardy dysk” (Hard Drive).
3. W panelach po prawej znajdziesz sekcję „Client Proofing Helper”.
   Uzupełnij:
   • Nazwa klienta
   • Folder wyjściowy
   • (opcjonalnie) Logo fotografa (PNG)
   • (opcjonalnie) Stopka FotoAsystent
4. Kliknij „Eksportuj”. W folderze klienta znajdziesz:
   ├─ /images/           — wyeksportowane zdjęcia
   ├─ index.html         — galeria proofingowa
   ├─ wybory_oryginalne_nazwy.txt
   ├─ wybory_komentarze.txt
   └─ manifest.csv, selections.csv (pomocnicze)

-------------------------------------------

🧩 DZIAŁANIE

Po otwarciu pliku „index.html” klient może:
   ✅ Zaznaczyć zdjęcia (checkbox)
   📝 Dodać notatki do każdego zdjęcia
   💾 Kliknąć „Zatwierdź wybory i wygeneruj pliki”

Zostaną pobrane dwa pliki TXT:
   1. wybory_oryginalne_nazwy.txt — jedna linia, bez rozszerzeń, rozdzielone spacjami
   2. wybory_komentarze.txt — po jednej pozycji na linię: NAZWA — komentarz

-------------------------------------------

📂 POWRÓT DO LIGHTROOM

1. Skopiuj zawartość „wybory_oryginalne_nazwy.txt”.
2. W module Biblioteka włącz filtr tekstowy (klawisz „\”). 
3. Ustaw: Tekst → Nazwa pliku → zawiera → [wklej zawartość].
4. Lightroom pokaże wybrane przez klienta zdjęcia.
5. Zaznacz wszystkie i oznacz np. zieloną etykietą (klawisz „6”).

-------------------------------------------

🧠 WSKAZÓWKI

- Klient nie potrzebuje żadnego programu — wystarczy przeglądarka.
- Można włączyć/wyłączyć stopkę z logo FotoAsystent.
- Własne logo fotografa wczytywane jest automatycznie (PNG).
- Proofy można otwierać lokalnie lub wysyłać klientowi w ZIP.

-------------------------------------------

📜 LICENCJA

Wtyczka jest darmowa do użytku prywatnego i komercyjnego.
Zachowaj informację o autorze i link do: https://fotoasystent.pl

-------------------------------------------
Kontakt:
FotoAsystent.pl — narzędzia i pomoc dla fotografów
Autor: Andrzej Kotas
E-mail: andrzej@andrzejkotas.pl
Instagram: @andrzejkotasphoto
-------------------------------------------
