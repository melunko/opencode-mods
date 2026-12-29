# OpenCode mods · desktop edition

Three mods for the [OpenCode](https://opencode.ai) desktop app. [Wersja polska](README.pl.md)

| Mod | What it does |
| --- | --- |
| [quality-opencode](https://github.com/melunko/quality-opencode) | Everyday comfort: questions instead of guesses, steps, plan approval, next steps, better prompts, a safety net |
| [opencode-voice-mod](https://github.com/melunko/opencode-voice-mod) | Voice dictation with a live preview |
| [opencode-routing](https://github.com/melunko/opencode-routing) | Choose when a conversation is summarised, better coding for the agent, and helpers on models you pick by hand |

## Install

Requires the [OpenCode desktop app](https://opencode.ai/download) 2.7 or newer and git. Open `~/.config/opencode/opencode.jsonc`
(on Windows `C:\Users\<you>\.config\opencode\opencode.jsonc`) and add the mods you want to `plugins`:

```jsonc
{
  "plugins": [
    "github:melunko/quality-opencode#main",
    "github:melunko/opencode-voice-mod#main",
    "github:melunko/opencode-routing#main"
  ]
}
```

Restart OpenCode and allow the mods when it asks. They update themselves: OpenCode looks for new versions at every start and
once a day.

On Windows with Node.js one command does the same, and moves older entries of these mods to the self-updating ones:

```sh
npx -y --allow-git=root github:melunko/opencode-mods
```

MIT
