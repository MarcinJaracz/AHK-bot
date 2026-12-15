# Sanakan Bot — AutoHotkey v2 Launcher & Automations
![Wersja](https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2FMarcinJaracz%2FAHK-bot%2Fmain%2Fchangelog.json&query=%24%5B0%5D.version&prefix=v&label=wersja&color=blue)

Zestaw narzędzi automatyzujących i interfejsów GUI napisany w **AutoHotkey v2.0** przeznaczony do wspomagania rozgrywki z botem **Sanakan** na Discordzie (z integracją API `alter.sanakan.pl` oraz zasobami `shinden.eu`).
*Mówiąc prościej-wpisuje za ciebie komendy przy restartach czy skłądaniu figurki*

> **Wersja skryptu:** `1.2.0`  
> **Wymagania:** Windows 10/11, **AutoHotkey v2.0**, uruchomiony klient **Discord** (`Discord.exe`).

---
## Instalacja

1. Zainstaluj **AutoHotkey v2.0**. [link do pobierania](https://www.autohotkey.com/v2/)
2. Przejdź do sekcji **[Releases](https://github.com/MarcinJaracz/AHK-bot/releases/tag/release.1.2.0)** w tym repozytorium i pobierz wydanie **launcher.1.2.0.zip** (lub pobierz bezpośrednio plik `Launcher.ahk` z gałęzi głównej).
3. Uruchom `Launcher.exe` i wskaż swój profil na `alter.sanakan.pl` (lub samo ID).
![powitanie](/screenshots/powitanie.png)

---

## Główne funkcje

### 1. Ekran główny (Launcher)
![panel boczny](/screenshots/panel_boczny.png)
* **Profil i statystyki na żywo** — automatyczne pobieranie nazwy użytkownika, koloru akcentu, karmy oraz portfela (`AC`, `TC`, `CT`, `PC`, `SC`) z API profilu, wraz z okrągłym awatarem z obwódką dopasowaną do koloru profilu.
* **Rozwijany panel boczny („Ulubione komendy”)** — szybkie wysyłanie własnych komend na wskazany kanał Discorda (np. `#komendy-1`, `#komendy-2`, `#przygody`, `#komendowe-kasyno`, `#pojedynkownia`), z możliwością dodawania, edycji, zmiany kolejności, usuwania oraz przypinania panelu.
* **Automatyczna aktualizacja** — sprawdzanie nowszej wersji skryptu w repozytorium GitHub przy starcie oraz wbudowany podgląd historii zmian (**Pomoc → Changelog**).



### 2. Ulepszenie do SSS
![ulepszacz](/screenshots/ulepszacz.png)
* Automatyzacja procesu ulepszania kart do rangi **SSS** dla wybranych rang początkowych (`E`, `D`, `C`, `B`, `A`, `S`).
* Obsługa dodatkowych opcji:
  * zmiana charakteru na **Tsundere**,
  * dokarmianie karty (`tortami` lub `fontannami`) o wskazaną liczbę sztuk,
  * tryb oszczędnościowy bez gorącej czekolady (zastępowanie mlekiem truskawkowym),
  * opcjonalne ofiarowanie karty po zakończeniu,
  * automatyczne tagowanie karty tagiem pobranym z profilu użytkownika.
* Ekran podsumowania po zakończeniu z podglądem karty.

### 3. Restarter
![restarter](/screenshots/restarter.png)
* Automatyzacja cyklu restartu karty (`s.restart`) wraz z sekwencją ulepszania, karmienia i używania przedmiotów dla zadanej liczby powtórzeń (z obsługą trybu bez gorącej czekolady).

### 4. Kalkulator figurki (kreator 3-etapowy)
* **Krok 1 (Ekwipunek)** — wklejenie wiadomości z ekwipunkiem części figurek, szkieletów i części uniwersalnych.
![kalkulator1](/screenshots/kalkulator1.png)
* **Krok 2 (Wybór figurki i elementów)** — wybór jakości docelowej (od `α` do `Ω` wraz z wymaganiami `PK` na część) oraz oznaczenie elementów już założonych (pomijanych przy kalkulacji).
![kalkulator2](/screenshots/kalkulator2.png)
* **Krok 3 (Raport i komendy)** — symulacja zużycia zasobów z optymalizacją `PK`, automatyczna korekta ID przedmiotów po wyzerowaniu zapasów, kolorowy raport oraz kopiowanie lub wysyłanie gotowej listy komend na Discorda.
![kalkulator3](/screenshots/kalkulator3.png)

### 5. Wyprawy
![wyprawy](/screenshots/wyprawy.png)
* Podgląd aktywnych wypraw z API profilu (w tym czas trwania, pozostały czas, orientacyjny koniec, linki do karty oraz postaci).
* Jedno kliknięcie odbioru wszystkich gotowych kart (`s.wyprawa koniec <WID>`) na kanale `#przygody`.
* **Monitoring w tle** — okresowe sprawdzanie gotowych wypraw i powiadomienia `TrayTip` z szybkim przywróceniem okna.

### 6. System motywów i personalizacja
![motywy](/screenshots/motywy.png)
* **17 wbudowanych motywów kolorystycznych** (m.in. *Light*, *Solarized Light*, *One Light*, *Dark*, *Discord Dark*, *Midnight Blue*, *Sanakan Dark*, *Dracula*, *Nord*, *Catppuccin Mocha*, *Gruvbox Dark*, *Tokyo Night*, *One Dark Pro*, *Monokai Pro*, *Rosé Pine*, *Kanagawa*, *Everforest Dark*) z podglądem na żywo i obsługą ciemnego paska tytułu (DWM) oraz niestandardowego rysowania kontrolek.
* Konfigurowalne **ID przedmiotów** oraz **link/ID profilu** zapisywane lokalnie w `%AppData%\SanakanBot\config.ini`.

---

## Skróty klawiszowe

| Skrót | Działanie |
| :--- | :--- |
| `F8` | Uruchamia makro dla aktualnie aktywnego trybu (*SSS*, *Restarter*, *Kalkulator figurki*, *Wyprawy*) |
| `F9` | Awaryjnie zatrzymuje aktualnie działające makro |

---

## Instalacja i uruchomienie

1. Zainstaluj **AutoHotkey v2.0** ze strony oficjalnej projektu.
2. Pobierz plik `Launcher.ahk` (oraz opcjonalnie `ikona.ico` do tego samego folderu — jeśli jej brak, skrypt spróbuje pobrać ją automatycznie).
3. Uruchom `Launcher.ahk` dwuklikiem.
4. Przy pierwszym uruchomieniu podaj link do swojego profilu na `alter.sanakan.pl` lub swoje ID użytkownika (możesz to też zmienić później w **Ustawienia → Profil**).

---

## Konfiguracja i pliki robocze

* **Ustawienia użytkownika:** `%AppData%\SanakanBot\config.ini` (motyw, profil/ID, ulubione komendy, ID przedmiotów, ustawienia powiadomień).
* **Pamięć podręczna grafik i skryptów pomocniczych:** `%Temp%\SanakanBotAssets` (przetwarzane awatary, obramowania gradientowe, konwersje obrazów).

---

## Uwagi dotyczące bezpieczeństwa i użytkowania

* Makra wysyłają komendy poprzez aktywację okna **Discorda** i symulację wpisywania tekstu (`SendText`) — w trakcie ich działania unikaj ręcznego pisania lub przełączania okien, które mogłyby przechwycić fokus.
* Korzystaj z automatyzacji odpowiedzialnie i zgodnie z regulaminem serwera oraz bota.

## Ciekawostki

* **Awaryjny zestaw startowy w panelu bocznym** — jeśli usuniesz wszystkie przyciski z panelu *Ulubione komendy* (np. w trybie edycji) i uruchomisz skrypt ponownie, program automatycznie przywróci domyślny zestaw startowych komend, żeby panel nigdy nie pozostał całkowicie pusty.
* **Płynne przełączanie okien bez skakania po ekranie** — podczas przełączania się między modułami (*Launcher*, *SSS*, *Restarter*, *Kalkulator figurki*, *Wyprawy*) aplikacja zapamiętuje aktualną pozycję okna na ekranie i otwiera kolejny widok w tym samym miejscu.
* **Inteligentne przeliczanie ID w kalkulatorze figurki** — jeśli zużyjesz wszystkie sztuki danego przedmiotu z ekwipunku i jego pozycja zniknie z listy, symulator automatycznie obniża ID kolejnych pozycji powyżej usuniętego wpisu, dzięki czemu wygenerowane komendy `s.usewc` zgadzają się z rzeczywistym ekwipunkiem w grze[cite: 9].
