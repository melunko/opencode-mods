#!/usr/bin/env node
// Installs these mods in OpenCode, or updates the ones that are already there.
import { spawnSync } from "node:child_process"
import { setTimeout as sleep } from "node:timers/promises"

const mods = ["quality-opencode", "opencode-voice-mod", "opencode-routing"]

/** Through the shell, because on Windows "opencode" can be a .cmd file, which cannot be started directly. */
const opencode = command => {
  const { status, stdout, stderr } = spawnSync(`opencode ${command}`, { shell: true, encoding: "utf8", windowsHide: true })
  return { ok: status === 0, text: `${stdout}${stderr}`.trim() }
}

async function installOrUpdate(target) {
  const added = opencode(`plugin add ${target}`)
  if (!added.ok || !added.text.includes("already configured")) return { ...added, state: "installed" }
  // An OpenCode service that has just started does not know its plugins for a few seconds.
  let updated = opencode(`plugin update ${target}`)
  for (let attempt = 0; attempt < 20 && updated.text.includes("not configured"); attempt++) {
    await sleep(1000)
    updated = opencode(`plugin update ${target}`)
  }
  return { ...updated, state: updated.text.includes("No plugin updates") ? "up to date" : "updated" }
}

if (!opencode("--version").ok) {
  console.error("OpenCode was not found. Install it first: https://opencode.ai")
  process.exit(1)
}
for (const mod of mods) {
  process.stdout.write(`${mod}: `)
  const { ok, state, text } = await installOrUpdate(`github:melunko/${mod}`)
  console.log(ok ? state : `failed\n${text}`)
  if (!ok) process.exitCode = 1
}
console.log("Restart OpenCode to use what changed.")
