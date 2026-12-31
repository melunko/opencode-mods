# Mody do OpenCode · edycja desktop

Cztery mody do aplikacji desktopowej [OpenCode](https://opencode.ai). [English version](README.md)

| Mod | Co robi |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Codzienna wygoda: pytania zamiast zgadywania, kroki, zatwierdzanie planu, cała praca agenta w jednej zakładce, proste drzewko gita, tryb samej rozmowy, ochrona przed groźnymi komendami |
| [opencode-looks](https://github.com/melunko/opencode-looks) | Szesnaście oryginalnych, ruchomych motywów z ramkami, ozdobami i efektami |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Dyktowanie głosem z podglądem na żywo |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Wybór, kiedy streszczać rozmowę, lepsze kodowanie agenta i pomocnicy na modelach, które wybierasz ręcznie |

## Instalacja i aktualizacja

W Windows otwórz **PowerShell** i wklej:

```powershell
irm https://raw.githubusercontent.com/melunko/opencode-mods/main/install.ps1 | iex
```

Komenda szuka Gita i [aplikacji desktopowej OpenCode](https://opencode.ai/download), a potem pokazuje listę. Strzałki przesuwają, spacja włącza i wyłącza
moda albo brakujący program, Enter zaczyna, Esc anuluje. Brakujące programy pochodzą z winget Microsoftu i nic się nie instaluje, zanim naciśniesz Enter.
Możesz najpierw [przeczytać skrypt](install.ps1).

Ta sama komenda później aktualizuje mody. Aktualizują się też same: OpenCode szuka nowych wersji przy każdym starcie i raz dziennie. Na końcu
komenda pyta, czy uruchomić ponownie wszystkie otwarte OpenCode. Przerywa to pracującego agenta. Zezwól na mody, gdy OpenCode zapyta.

### Ręcznie albo w innym systemie

Potrzebujesz OpenCode 2.7 lub nowszego i gita. Otwórz `~/.config/opencode/opencode.jsonc`, dopisz wybrane mody do `plugins` i uruchom OpenCode ponownie:

```jsonc
{
  "plugins": [
    "github:melunko/quality-opencode#main",
    "github:melunko/opencode-looks#main",
    "github:melunko/opencode-voice-mod#main",
    "github:melunko/opencode-routing#main"
  ]
}
```

Żeby odinstalować moda, usuń jego wpis. Mody były sprawdzane tylko w Windows 11.

MIT
