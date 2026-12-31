#!/usr/bin/env node
// Starts install.ps1, for people who use the older npx command.
import { spawnSync } from "node:child_process"
import path from "node:path"
import { fileURLToPath } from "node:url"

if (process.platform !== "win32") {
  console.error(`This command is for Windows. On another system add this to ~/.config/opencode/opencode.jsonc and restart OpenCode:
  "plugins": [${["quality-opencode", "opencode-looks", "opencode-voice-mod", "opencode-routing"].map(mod => `"github:melunko/${mod}#main"`).join(", ")}]`)
  process.exit(1)
}
// Read as UTF-8 by hand: Windows PowerShell takes a script file for the system's old encoding.
const powershell = path.join(process.env.SystemRoot ?? "C:\\Windows", "System32", "WindowsPowerShell", "v1.0", "powershell.exe")
const run = "Invoke-Expression ([IO.File]::ReadAllText($env:OPENCODE_MODS_SCRIPT, [Text.Encoding]::UTF8))"
process.exitCode = spawnSync(powershell, ["-NoProfile", "-Command", run], { stdio: "inherit", env: { ...process.env, OPENCODE_MODS_SCRIPT: fileURLToPath(new URL("install.ps1", import.meta.url)) } }).status ?? 1
