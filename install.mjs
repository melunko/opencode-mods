#!/usr/bin/env node
// Installs these mods in the OpenCode desktop app. They then update themselves.
import { spawnSync } from "node:child_process"
import { existsSync } from "node:fs"
import path from "node:path"

const mods = ["quality-opencode", "opencode-voice-mod", "opencode-routing"]
/** "#main" tells OpenCode to follow the branch: it looks for a new version at every start and once a day. */
const target = mod => `github:melunko/${mod}#main`

// The app brings this program along and uses it for its own server.
const program = path.join(process.env.LOCALAPPDATA ?? "", "Programs", "ai.opencode.desktop", "opencode-cli.exe")
if (!existsSync(program)) {
  console.error(`The OpenCode desktop app for Windows was not found. Get it from https://opencode.ai/download

On another system add this to ~/.config/opencode/opencode.jsonc and restart OpenCode:
  "plugins": [${mods.map(mod => `"${target(mod)}"`).join(", ")}]`)
  process.exit(1)
}
const opencode = (...args) => {
  const { status, stdout, stderr } = spawnSync(program, ["plugin", ...args], { encoding: "utf8", windowsHide: true })
  return { ok: status === 0, text: `${stdout}${stderr}`.trim() }
}
for (const mod of mods) {
  process.stdout.write(`${mod}: `)
  opencode("remove", `github:melunko/${mod}`) // an older entry, which would stay on its version
  const { ok, text } = opencode("add", target(mod))
  console.log(ok ? text.includes("already configured") ? "already there, updates itself" : "installed" : `failed\n${text}`)
  if (!ok) process.exitCode = 1
}
console.log("Restart OpenCode and allow the mods when it asks.")
