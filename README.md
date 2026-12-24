# RobloxTemplate

A starting point for Roblox games built from this repo with Rojo, Wally, Lute and Jest.

## Setup

Create a repo with GitHub's **Use this template** button, clone it, then run the setup script from its folder.

On Mac or Linux:

```bash
./setup.sh "My Game"
```

On Windows:

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1 "My Game"
```

Commit or stash any changes first. Setup installs Rokit and the tools, names the project, installs packages, creates
`.env`, offers to install Rojo's Studio plugin, then commits and pushes the new name. Without a name it uses the
repo's. Rokit asks you to trust each tool the first time.

To change the name later, run `lute run rename "New Name"` and commit the result. This only changes the name inside
the repo. The name players see is set on the experience in Creator Hub.

After cloning a project that's already set up, run `rokit install` instead.

`lute run check` installs packages on first run, then checks formatting, lints, type checks and builds
`build/place.rbxl`. Open that file in Studio and run `rojo serve` to sync code while you work.

## Editor

VS Code suggests the Luau LSP and StyLua extensions (`.vscode/extensions.json`). Luau LSP shows type errors as you
type. Lute has no editor extension, so lint findings come from tasks: run **Tasks: Run Build Task**
(Cmd/Ctrl+Shift+B) for `lute lint`, or run the `lute run check` task, and findings show in the Problems tab.

## Testing and publishing

Tests and publishing use Open Cloud. Create three places (test, dev and prod; test and dev can be the same),
then an API key owned by your user (not a group) with:

- `universe-places:write` and `luau-execution-sessions:write` on the test place
- `universe:publish` on the dev and prod places
- `universe:write` on the dev and prod experiences, for `--restart`

Copy `.env.example` to `.env` and fill it in, then:

```bash
lute run test
lute run publish --target dev
```

`publish` runs the check and the tests before uploading.

Running servers keep the version they started with, and new players can still be matched into them. Add
`--restart` to restart servers that run an older version once the upload finishes, so everyone moves to the new one.
Servers already on the new version are left alone. `--bleed-off <minutes>` (1 to 60) stops matchmaking into the old
servers and gives players that long to leave before they close. Restarting needs `universe:write` on the
experience and the `ROBLOX_DEV_UNIVERSE_ID` or `ROBLOX_PROD_UNIVERSE_ID` variable. A scheduled restart fires
`DataModel.ServerRestartScheduled` on affected servers, which the game can use to warn players.

## CI

- **Check** runs on every push and pull request.
- **Test** and **Publish** are started by hand from the Actions tab. Set the `ROBLOX_API_KEY` secret and the
  place and universe ID variables from `.env.example` in the repository settings. Publish restarts outdated
  servers by default; untick **restart** to skip it, or set **bleed_off_minutes** to delay it. To require approval before publishing
  to prod, add a protection rule to the `prod` environment.

## Module imports

Use `require("@Packages/React")` for Wally packages and `require("@Shared/State")` for shared game code.
Use relative paths for siblings (`./ScoreLabel`) and `@self` for children of an entry script (`@self/ui/App`).
Tests can import `@DevPackages/JestGlobals`, `@Tests/helpers/render`, and modules under `@Client` or `@Server`.
`@Client` points to the StarterPlayerScripts template. Use relative paths inside the running client to load its own copies.

Keep the filesystem aliases in `.config.luau` and Roblox paths in `dev/aliases.luau` in sync.
Rojo mounts the latter as a `.config` ModuleScript in each service or container that needs it.

## Layout

- `src/server`, `src/client`, `src/shared`: game code
- `tests/`: Jest specs (`*.spec.luau`), with `tests/helpers/render.luau` for UI tests
- `dev/`: test runners for Studio and Open Cloud
- `.lute/`: the check, test and publish scripts
