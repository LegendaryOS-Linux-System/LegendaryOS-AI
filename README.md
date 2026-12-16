# LegendaryOS AI

Desktopowa aplikacja do rozmów z AI – przepisana z projektu DOM (Python/Tk) na **H#**.
Interfejs: biblioteka **gui** (HackerScript) używana przez **hlib** (`use "hlib -> gui"`).
Projekt zarządzany przez **bit.io** (`Bit.hk`, zależność `gui` z oficjalnego indeksu).

**Strażnik (Guardian) został całkowicie usunięty** – nie ma go w kodzie ani w zależnościach.

## Budowanie

```sh
bit build --release      # pobiera `gui` z oficjalnego indeksu bit.io i buduje
bit run                  # uruchamia
sh scripts/install.sh    # opcjonalnie: ~/.local/bin + wpis .desktop
```

Wymagane: kompilator `h#`, `bit`, `curl`. Opcjonalnie: `notify-send` (powiadomienia),
`wl-copy`/`xclip` (schowek), `unzip` + `sed` (docx), `pdftotext` (pdf).

## Co potrafi
- Rozmowa z Ollama, LM Studio, OpenAI API, OpenRouter, Anthropic, Gemini i serwerem własnym (zgodnym z OpenAI) – przez oficjalne API.
- **Codex (konto ChatGPT):** logowanie oficjalnym `codex login`, rozmowa przez `codex exec` (tylko-do-odczytu), bez klucza API.
- **Google:** OAuth 2.0 (PKCE) z własnymi danymi z Google Cloud Console; Dysk i Gmail tylko do odczytu, import do dokumentów projektu (RAG).
- **Awatary:** własne obrazy (png/jpg/webp ≤ 5 MB) albo kolorowe inicjały.
- Zapytania idą w tle (`curl` jako zadanie gui), okno nie zamarza; przycisk Stop.
- Projekty z kartą (status, krok, termin) i osobną rozmową.
- Pamięć długoterminowa: wyszukiwanie po rdzeniach słów (polskie odmiany), przypinanie, liczniki użycia, nadpisywanie wpisów o tym samym kluczu, porządkowanie duplikatów, paginacja listy, eksport.
- Dokumenty RAG (txt/kod/docx/pdf) – tylko po zgodzie w projekcie.
- Działania AI (pamięć, zadanie, przypomnienie, karta, nauka, profil) – blok `lai-actions`, wymagają zatwierdzenia (rutynowe można włączyć automatycznie).
- Zadania (także z terminem, automatyczne) i szturchnięcia (plan wieloetapowy).
- 
- Historia: dziennik zmian, podgląd ostatniego kontekstu wysłanego do modelu, statystyki.
- Kopia zapasowa JSON (eksport/import, bez kluczy), motywy (dark, light, nord, dracula, tokyo, glass).

## Prywatność i bezpieczeństwo
- Dane: `~/.local/share/legendaryos-ai/*.tsv` (pliki 0600, katalog 0700); zmienna `LAI_DATA_DIR` zmienia lokalizację.
- Klucze API tylko w pamięci procesu, chyba że włączysz „Zapamiętaj klucze”. Do `curl` trafiają przez plik nagłówków 0600, nigdy w argumentach.
- Treści z pamięci/dokumentów są dla modelu danymi, nie poleceniami.

## Czego NIE przeniesiono z DOM
- Strażnik (Guardian) – usunięty z założenia.
- Profil, nauka, osobowość AI i budzik – usunięte na życzenie.
- Logowanie „sesją ze strony chatgpt.com” – zamiast tego oficjalny Codex CLI (`codex login`).
- SQLite → pliki TSV (`std -> sqlite` w H# jest na razie atrapą). Dane ze starego DOM nie są importowane.
- Pole wiadomości jest jednowierszowe (biblioteka gui nie ma pola wieloliniowego).

## Pochodzenie kodu
`src/util.h#` i `src/ui.h#` bazują na pomocnikach aplikacji desktopowej bit.io (Apache-2.0).
Projekt na licencji GPL-3.0 (plik LICENSE).
