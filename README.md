# OpenCode mods

Three mods for the [OpenCode](https://opencode.ai) terminal, installed or updated with one command. [Wersja polska](README.pl.md)

```sh
npx -y github:melunko/opencode-mods
```

Run it again whenever you want the newest versions, then restart OpenCode. Requires OpenCode 2.6.7 or newer, Node.js 18 or
newer and git.

| Mod | What it does |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Everyday comfort: the agent's steps and pictures live, one plain menu, questions instead of guesses, a safety net |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Voice dictation with a live preview |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Helpers on models you pick by hand, and better coding for the agent itself |

The command only runs `opencode plugin add` and `opencode plugin update` for these three. Your other plugins stay as they are.

Want just one, or have no Node.js? Use OpenCode itself:

```sh
opencode plugin add github:melunko/quality-opencode
opencode plugin update github:melunko/quality-opencode
opencode plugin remove github:melunko/quality-opencode
```

MIT
