# Holo – interaktywna holograficzna Droga Mleczna

Program na Raspberry Pi wyświetlający **Drogę Mleczną** do projekcji „holograficznej”:
ekran leży na dole, a obraz odbija się w plexi ustawionym pod kątem 45° (efekt
**Pepper's ghost**). Obraz obraca się przeciąganiem myszą, a z mapy galaktyki
wchodzi się do trzech szczegółowych scen 3D.

![podgląd](docs/preview.png)

## Co jest w środku

- **Mapa Drogi Mlecznej** – 20 000 gwiazd: poprzeczka, 4 ramiona spiralne, Ramię Oriona.
  Trzy klikalne miejsca: czarna dziura, Pulsar w Krabie i Słońce.
- **Sagittarius A\*** – dysk akrecyjny 3D z efektem Dopplera, soczewkowanie grawitacyjne
  (obraz tylnej części dysku nad i pod cieniem), cień i pierścień fotonowy, gwiazda S2
  i inne gwiazdy S na orbitach Keplera.
- **Pulsar w Krabie** – wirująca gwiazda neutronowa z wiązkami (błyska, gdy wiązka
  omiata widza), liniami pola magnetycznego, torusem i dżetami w Mgławicy Kraba.
- **Układ Słoneczny** – Słońce, 8 planet w 3D (oświetlone przez Słońce – widać fazy,
  obracają się wokół prawdziwie nachylonych osi), pierścienie Saturna z cząstek
  z przerwą Cassiniego i cieniem planety, pas planetoid.
- Każdy obiekt ma kartę z **prawdziwymi danymi**.
- **Tryb pokazowy** – po minucie bez ruchu myszy program sam odwiedza wszystkie sceny.
- **Domyślnie bez napisów** – widać tylko grafikę, a karta z parametrami pojawia się po
  kliknięciu. Klikalne obiekty delikatnie „oddychają” poświatą. Napisy pomocnicze
  (nazwy, podpisy, podpowiedzi) włącza `--labels` albo klawisz `t`.

## Obsługa

| Akcja | Działanie |
|---|---|
| przeciąganie lewym przyciskiem | obrót w bok i w pionie – pełne 360° (także od spodu), z bezwładnością |
| kliknięcie obiektu na mapie | wlot do sceny 3D i karta głównego obiektu (z napisami: najpierw karta, drugie kliknięcie = wejście) |
| kliknięcie obiektu w scenie | przybliżenie i karta z parametrami |
| klik w pustą przestrzeń | odznaczenie |
| prawy przycisk / `Esc` | wstecz |
| kółko myszy | przybliżanie / oddalanie |
| `t` | napisy pomocnicze wł./wył. |
| `c` | ekran kalibracji odbicia (`h`, `v` – odbicia) |
| `spacja` | pauza |
| `+` / `-` | prędkość animacji |
| `g` | poświata wł./wył. |
| `f` | licznik FPS |
| `q` | wyjście |

## Uruchomienie na komputerze (do testów)

```bash
python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/python -m holo --windowed
```

## Uruchomienie na Raspberry Pi

Pełna instrukcja krok po kroku (od pustej karty SD do autostartu): **[docs/raspberry-pi.md](docs/raspberry-pi.md)**.

W skrócie, na Raspberry Pi OS (64-bit) z pulpitem:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Dnsflr/holo/main/tools/pi/install.sh)
sudo reboot
```

Holo startuje samo po włączeniu Pi. Opcje (np. odbicie pod plexi `--flip-v`) wpisuje się
w pliku `~/.config/holo/options`, a kalibrację odbicia włącza klawisz `c`.

## Opcje

`python3 -m holo --help` pokazuje wszystkie. Najważniejsze:

| Opcja | Opis |
|---|---|
| `--flip-h`, `--flip-v` | odbicie obrazu pod plexi (ustal przez `--calibrate`) |
| `--labels` | napisy pomocnicze (nazwy, podpisy, podpowiedzi) |
| `--stars 20000` | liczba gwiazd galaktyki |
| `--tour-after 60` | po ilu sekundach bezczynności startuje tryb pokazowy (0 = nigdy) |
| `--windowed` | okno zamiast pełnego ekranu |

## Wydajność

Program liczy obraz w mniejszej rozdzielczości (domyślnie wysokość 540 pikseli), a na pełny
ekran powiększa go karta graficzna – w odbiciu na plexi różnica jest niezauważalna.
Jakość (liczba rysowanych cząstek, miękki gaz, poświata) **dopasowuje się sama** do szybkości
komputera. Klawisz `f` pokazuje FPS, czas pracy nad klatką i bieżący stopień jakości.

| Opcja | Opis |
|---|---|
| `--hd` | **laptop / PC**: obraz w pełnej rozdzielczości ekranu |
| `--ultra` | **mocny komputer**: pełna rozdzielczość, 2× więcej gwiazd, 60 FPS |
| `--render-height 540` | wysokość liczonej klatki: 360 (słaby sprzęt), 540, 720 (mocny), 0 = pełna |
| `--quality auto` | `auto`, `high`, `medium`, `low` |
| `--fps 30` | limit klatek na sekundę |

Pomiar wydajności każdego poziomu (działa też na Raspberry Pi, bez okna):

```bash
python3 tools/bench.py                       # domyślne ustawienia
python3 tools/bench.py --quality low --render-height 360
```

Wynik poniżej ~33 ms/klatkę oznacza płynne 30 FPS.

## Własne obiekty

Wszystkie obiekty i ich opisy są w pliku `holo/data/milky_way.json`. Możesz dopisać
nowy, kopiując istniejący wpis i zmieniając jego `id`, nazwę, pozycję i parametry.
Pozycję w galaktyce podaje się we współrzędnych galaktycznych (`l`, `b` w stopniach)
i odległości w kiloparsekach (`dist_kpc`, 1 kpc ≈ 3 260 lat świetlnych) – takie dane
znajdziesz w Wikipedii przy każdym obiekcie.

## Testy

```bash
.venv/bin/pip install -r requirements-dev.txt
.venv/bin/python -m pytest
```

## Struktura kodu

```
holo/
  main.py       – pętla główna, nawigacja (wybór, obracanie, przejścia, tryb pokazowy)
  levels.py     – mapa Drogi Mlecznej i Układ Słoneczny
  scenes/blackhole3d.py – scena 3D czarnej dziury (dysk, Doppler, soczewkowanie, gwiazdy S)
  scenes/crab.py        – scena 3D Pulsara w Krabie
  galaxy.py     – generator Drogi Mlecznej
  blackhole.py  – mały animowany znacznik Sgr A* na mapie
  catalog.py    – wczytywanie katalogu obiektów, przeliczanie współrzędnych
  camera.py     – kamera 3D: płynne loty, obracanie myszą z bezwładnością
  render.py     – szybkie rysowanie gwiazd (numpy) i poświata
  planets.py    – planety 3D (oświetlenie, tekstury, osie) i pierścienie Saturna
  sprites.py    – obrazki gwiazd, mgławic, gromad, Słońca
  ui.py         – kursor, karta informacji, poświaty, podpisy, kalibracja
  picking.py    – wybór obiektu kursorem
  output.py     – odbicie obrazu pod plexi
  data/milky_way.json – katalog obiektów
```
