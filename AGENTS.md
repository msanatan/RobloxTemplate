# Agent instructions

## Commands

- `rokit install`: install the toolchain
- `lute run rename "New Name"`: rename the project in `README.md`, `default.project.json`, `wally.toml` and `wally.lock`
- `lute run check`: install packages if missing, then format check, lint, type check and build. Must pass before committing
- `stylua src tests dev .lute`: format
- `lute lint --auto-fix src tests dev .lute`: apply lint fixes
- `lute run test`: run the Jest suite in Open Cloud (needs `.env`, see `.env.example`)
- `lute run publish --target dev|prod [--restart [--bleed-off <minutes>]]`: check, test, publish the built place, then optionally restart servers running an older version

## Testing

- Tests live in `tests/` as `*.spec.luau` and use Jest (`roblox/jest`)
- In Studio, run `require(game.ServerStorage.RunTests)()` from the command bar or the Studio MCP. Jest caches its config per Studio session, so reopen the place after changing `tests/jest.config.luau` or `tests/setup.luau`
- UI tests render pure components (plain props) through `tests/helpers/render.luau`. Keep components that read the live game thin

## Gotchas

- Lint fails on any finding, including `prefer_const`: use `const` for bindings that are never reassigned
- react-luau's types reject `React.createElement` with function components under the new Luau solver, so `lute run check` reports those calls until it's fixed upstream. Don't work around them with casts in game code
- React's test flags are set on `ReactGlobals` in `tests/setup.luau`, not on `_G`
- After adding a Wally package, delete `Packages/` and `DevPackages/` and rerun `lute run check` so package types are regenerated

## Place

- The place is built from this repo by Rojo; anything changed only in Studio is lost on the next build. Save world changes back into the repo
