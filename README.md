# RobloxTemplate

A starting point for Roblox games built from this repo with Rojo, Wally, Lute and Jest.

## Setup

```bash
rokit install
lute run check
```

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

Copy `.env.example` to `.env` and fill it in, then:

```bash
lute run test
lute run publish --target dev
```

`publish` runs the check and the tests before uploading.

## CI

- **Check** runs on every push and pull request.
- **Test** and **Publish** are started by hand from the Actions tab. Set the `ROBLOX_API_KEY` secret and the
  place ID variables from `.env.example` in the repository settings. To require approval before publishing
  to prod, add a protection rule to the `prod` environment.

## Layout

- `src/server`, `src/client`, `src/shared`: game code
- `tests/`: Jest specs (`*.spec.luau`), with `tests/helpers/render.luau` for UI tests
- `dev/`: test runners for Studio and Open Cloud
- `.lute/`: the check, test and publish scripts
