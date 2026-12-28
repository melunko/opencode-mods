# Mody do OpenCode

Trzy mody do terminala [OpenCode](https://opencode.ai), instalowane i aktualizowane jedną komendą. [English version](README.md)

```sh
npx -y github:melunko/opencode-mods
```

Uruchom ją ponownie, gdy chcesz mieć najnowsze wersje, a potem zrestartuj OpenCode. Wymaga OpenCode 2.6.7 lub nowszego,
Node.js 18 lub nowszego i gita.

| Mod | Co robi |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Codzienna wygoda: kroki i zdjęcia agenta na żywo, jedno proste menu, pytania zamiast zgadywania, ochrona przed groźnymi komendami |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Dyktowanie głosem z podglądem na żywo |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Pomocnicy na modelach, które wybierasz ręcznie, i lepsze kodowanie samego agenta |

Komenda uruchamia tylko `opencode plugin add` i `opencode plugin update` dla tych trzech. Innych pluginów nie rusza.

Chcesz tylko jeden albo nie masz Node.js? Użyj samego OpenCode:

```sh
opencode plugin add github:melunko/quality-opencode
opencode plugin update github:melunko/quality-opencode
opencode plugin remove github:melunko/quality-opencode
```

MIT
