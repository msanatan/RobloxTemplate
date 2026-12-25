# Agent instructions

## Commands

- `rokit install`: install the toolchain
- `lute run rename "New Name"`: rename the project in `README.md`, `default.project.json`, `wally.toml` and `wally.lock`
- `lute run check`: install packages if missing, then format check, lint, type check and build. Must pass before committing
- `stylua src tests dev .lute`: format
- `lute lint --auto-fix src tests dev .lute`: apply lint fixes
- `lute run publish [--dev] [--restart [--bleed-off <minutes>]]`: check, publish the built place, then optionally restart servers running an older version. Publishes to the real game unless `--dev` is passed, which uses `.env.dev`

## Testing

- Tests live in `tests/` as `*.spec.luau` and use Jest (`roblox/jest`)
- After changing game code, run the tests in Studio through the Roblox Studio MCP: rebuild with `rojo build --output build/place.rbxl`, open that file, and execute `return require(game.ServerStorage.RunTests)()` in Edit mode. It returns `true` when everything passes; the details are in the console
- Reopen the place after changing code or test config, because Studio and Jest cache modules per session
- After changing gameplay or UI, also play it in Studio and check the console, including at phone size
- UI tests render pure components (plain props) through `tests/helpers/render.luau`. Keep components that read the live game thin

## Gotchas

- Lint fails on any finding, including `prefer_const`: use `const` for bindings that are never reassigned
- react-luau's types reject `React.createElement` with function components under the new Luau solver, so `lute run check` reports those calls until it's fixed upstream. Don't work around them with casts in game code
- Require across the game with `@game/...` paths, not custom aliases: Jest can't resolve aliases in Studio
- React's test flags are set on `ReactGlobals` in `tests/setup.luau`, not on `_G`
- After adding a Wally package, delete `Packages/` and `DevPackages/` and rerun `lute run check` so package types are regenerated

## Place

- `release.project.json` is the published game. `default.project.json` adds Jest and the tests on top for Studio, `rojo serve` and editors. Add anything the game needs to `release.project.json`; only test tooling goes in `default.project.json`
- The place is built from this repo by Rojo; anything changed only in Studio is lost on the next build. Save world changes back into the repo
