# Holo na Raspberry Pi – krok po kroku

Instrukcja dla osoby, która pierwszy raz ma w ręku Raspberry Pi. Pi działa tu jak
„odtwarzacz”: po włączeniu zasilania samo uruchamia Holo na pełnym ekranie.

## 0. Co jest potrzebne

| Rzecz | Uwagi |
|---|---|
| Raspberry Pi 4 (lub 5) | Pi 4 wystarczy – program sam dopasuje jakość |
| Karta microSD 16–32 GB | najlepiej oznaczona A1 lub A2 |
| Zasilacz USB-C 5 V / 3 A (15 W) | oficjalny zasilacz Pi. Słaba ładowarka do telefonu = zawieszanie i zwalnianie |
| Kabel **micro-HDMI → HDMI** | Pi 4 ma małe gniazda micro-HDMI, nie zwykłe HDMI |
| Mysz (i na początek klawiatura) | do obsługi i kalibracji |
| Radiator / obudowa z wentylatorem | zalecane – Pi 4 pod obciążeniem się grzeje |

## 1. Wgranie systemu na kartę (z komputera)

1. Zainstaluj **Raspberry Pi Imager** (Fedora: `sudo dnf install rpi-imager`,
   Windows/macOS: raspberrypi.com/software).
2. Włóż kartę do czytnika i uruchom Imager.
3. Wybierz: **Urządzenie** – Raspberry Pi 4, **System** – Raspberry Pi OS (64-bit),
   **Pamięć** – Twoja karta. Wszystko, co jest na karcie, zostanie skasowane.
4. Gdy Imager zapyta o ustawienia systemu, wybierz **Edytuj ustawienia**:
   - nazwa hosta: `holo`
   - nazwa użytkownika: `holo`, hasło: wymyśl i zapamiętaj
   - Wi-Fi: nazwa sieci i hasło, kraj: `PL`
   - strefa czasowa: `Europe/Warsaw`, klawiatura: `pl`
   - zakładka **Usługi**: włącz **SSH**. Jeśli instalację robisz z innego komputera
     (jak w tym projekcie – z laptopa), wybierz logowanie kluczem i wklej klucz publiczny
     (`cat ~/.ssh/id_ed25519.pub`).
5. Zapisz, zatwierdź i poczekaj, aż Imager skończy zapis i weryfikację.

## 2. Pierwsze uruchomienie

1. Włóż kartę do Pi (gniazdo od spodu), podłącz zasilanie. Czerwona dioda – zasilanie,
   migająca zielona – Pi pracuje.
2. Pierwszy start trwa 2–3 minuty (system się rozpakowuje).
3. Z komputera w tej samej sieci: `ping holo.local`, potem `ssh holo@holo.local`.

## 3. Instalacja Holo

Na Pi (przez SSH albo w terminalu na Pi):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Dnsflr/holo/main/tools/pi/install.sh)
sudo reboot
```

Skrypt aktualizuje system, pobiera program, instaluje biblioteki, ustawia autostart,
logowanie do pulpitu bez hasła i wyłącza wygaszanie ekranu.

## 4. Monitor i plexi

1. Podłącz monitor do gniazda **HDMI0** (to bliżej gniazda zasilania) i mysz.
2. Włącz Pi – po chwili Holo wystartuje samo.
3. Na konstrukcji z plexi naciśnij `c` (kalibracja). Wciskaj `h` / `v`, aż napisy
   w odbiciu będą czytelne. Na ekranie zobaczysz, jakie opcje wpisać (np. `--flip-v`).
4. Dopisz je w pliku `~/.config/holo/options` (np. `nano ~/.config/holo/options`)
   i uruchom Pi ponownie.

## Przydatne polecenia

| Polecenie (na Pi) | Co robi |
|---|---|
| `~/holo/tools/pi/update.sh` | aktualizacja Holo do najnowszej wersji i restart |
| `nano ~/.config/holo/options` | zmiana opcji programu |
| `tail -n 50 ~/.config/holo/holo.log` | ostatnie komunikaty programu |
| `~/holo/.venv/bin/python ~/holo/tools/bench.py --render-height 360` | pomiar wydajności |
| `vcgencmd get_throttled` | `0x0` = zasilanie i temperatura OK |
| `vcgencmd measure_temp` | temperatura procesora |
| `sudo reboot` / `sudo poweroff` | restart / wyłączenie |

Pi wyłączaj poleceniem `sudo poweroff` (albo z menu), a nie wyciągając wtyczkę –
nagłe odcięcie prądu może uszkodzić kartę.

## Gdy coś nie działa

- **`holo.local` nie odpowiada** – odczekaj jeszcze minutę; sprawdź, czy Pi i komputer są w tej
  samej sieci Wi-Fi; adres Pi znajdziesz też na liście urządzeń w panelu routera.
- **Ikona błyskawicy na ekranie / `get_throttled` różne od `0x0`** – za słaby zasilacz albo kabel.
- **Czarny ekran** – monitor musi być w gnieździe HDMI0 i włączony przed Pi.
- **Program się tnie** – w `~/.config/holo/options` zmniejsz `--render-height` (np. 300)
  albo dopisz `--quality low`.
- **Program się nie uruchamia** – zajrzyj do `~/.config/holo/holo.log`.
