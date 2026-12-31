# OpenCode mods · desktop edition

Four mods for the [OpenCode](https://opencode.ai) desktop app. [Wersja polska](README.pl.md)

| Mod | What it does |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Everyday comfort: questions instead of guesses, steps, plan approval, everything the agent did in one tab, a simple git tree, a mode that only talks, a safety net |
| [opencode-looks](https://github.com/melunko/opencode-looks) | Sixteen original animated themes, with frames, ornaments and effects |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Voice dictation with a live preview |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Choose when a conversation is summarised, better coding for the agent, and helpers on models you pick by hand |

## Install or update

On Windows open **PowerShell** and paste:

```powershell
irm https://raw.githubusercontent.com/melunko/opencode-mods/main/install.ps1 | iex
```

It looks for Git and the [OpenCode desktop app](https://opencode.ai/download) and shows a list. Up and Down move, Space turns a mod or a missing
program on or off, Enter starts, Esc cancels. Missing programs come from Microsoft's winget, and nothing is installed before you press Enter. You can
[read the script](install.ps1) first.

The same command updates the mods later. They also update themselves: OpenCode looks for new versions at every start and once a day. At the end
it asks whether to restart every open OpenCode, which stops an agent that is working. Allow the mods when OpenCode asks.

### By hand, or on another system

You need OpenCode 2.7 or newer and git. Open `~/.config/opencode/opencode.jsonc`, add the mods you want to `plugins` and restart OpenCode:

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

To uninstall a mod, remove its line. The mods were only tested on Windows 11.

MIT
