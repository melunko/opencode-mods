# Mody do OpenCode · edycja desktop

Trzy mody do aplikacji desktopowej [OpenCode](https://opencode.ai). [English version](README.md)

| Mod | Co robi |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Codzienna wygoda: pytania zamiast zgadywania, kroki, zatwierdzanie planu, kolejne kroki, lepsze wiadomości, ochrona przed groźnymi komendami |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Dyktowanie głosem z podglądem na żywo |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Wybór, kiedy streszczać rozmowę, lepsze kodowanie agenta i pomocnicy na modelach, które wybierasz ręcznie |

## Instalacja

Wymaga [aplikacji desktopowej OpenCode](https://opencode.ai/download) 2.7 lub nowszej i gita. Otwórz `~/.config/opencode/opencode.jsonc`
(w Windows `C:\Users\<ty>\.config\opencode\opencode.jsonc`) i dopisz wybrane mody do `plugins`:

```jsonc
{
  "plugins": [
    "github:melunko/quality-opencode#main",
    "github:melunko/opencode-voice-mod#main",
    "github:melunko/opencode-routing#main"
  ]
}
```

Uruchom OpenCode ponownie i zezwól na mody, gdy zapyta. Aktualizują się same: OpenCode szuka nowych wersji przy każdym starcie
i raz dziennie.

W Windows z Node.js to samo robi jedna komenda, która przy okazji zmienia starsze wpisy tych modów na samoaktualizujące się:

```sh
npx -y --allow-git=root github:melunko/opencode-mods
```

MIT
