# RobloxTemplate

Template for making Roblox games with agents that actually scales. 

## Setup

Create a repo with GitHub's **Use this template** button, clone it, then run the setup script from its folder.

On Mac:

```bash
./setup.sh "My Game"
```

On Windows:

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1 "My Game"
```

Commit or stash any changes first. Setup installs Rokit and the tools, names the project, installs packages, creates `.env`, offers to install Rojo's Studio plugin, then commits and pushes the new name. Without a name it uses the repo's. Rokit asks you to trust each tool the first time.

To change the name later, run `lute run rename "New Name"` and commit the result. This only changes the name inside the repo. The name players see is set on the experience in Creator Hub.

After cloning a project that's already set up, run `rokit install` instead.

## Working with repo

`lute run check` installs packages on first run, then checks formatting, lints, type checks and builds `build/place.rbxl`. Open that file in Studio and run `rojo serve` to sync code while you work.

## Testing

Tests are for game rules and UI, and live in `tests/`. Run them in Studio after making changes, before you publish. Ask your agent to run them through the Roblox Studio MCP, or open `build/place.rbxl` and paste this in the command bar:

```lua
require(game.ServerStorage.RunTests)()
```

Tests don't replace playing the game, so try gameplay and UI changes in Studio too, including at phone size.

## Publishing

Create your game's experience in [Creator Hub](https://create.roblox.com), then an Open Cloud API key owned by you, not a group. Give it these permissions on the experience:

- `universe:publish` to publish
- `universe:write` to restart servers

Fill in `.env` with the key, universe ID and place ID, then:

```bash
lute run publish
```

Publishing runs the check first, but not the tests.

Servers that are already running stay on the old version. Add `--restart` to move everyone to the new one, and `--bleed-off 10` to give players 10 minutes to leave before the old servers close.

### Optional: a dev copy

To try changes before players get them, create a second experience, copy `.env.example` to `.env.dev` and fill it in. Then add `--dev`:

```bash
lute run publish --dev
```

## CI

- **Check** runs on every push and pull request.
- **Publish** is started by hand from the Actions tab and uses your real game. In the repository settings, add `ROBLOX_API_KEY` as a secret, and `ROBLOX_UNIVERSE_ID` and `ROBLOX_PLACE_ID` as variables.
- Publish restarts old servers by default. Untick **restart** to skip it, or set **bleed_off_minutes** to delay it.
- To require approval before publishing, add a protection rule to the `production` environment.

## Module imports

Start with `@game` for anything in another part of the game, such as `require("@game/ReplicatedStorage/Packages/React")` or `require("@game/ReplicatedStorage/Shared/State")`. Use relative paths for siblings (`./ScoreLabel`) and `@self` for children of an entry script (`@self/ui/App`).

Custom aliases like `@Packages` work in the game, but Jest can't load them in Studio.

## Layout

- `src/server`, `src/client`, `src/shared`: game code
- `tests/`: Jest specs (`*.spec.luau`), with `tests/helpers/render.luau` for UI tests
- `dev/`: the test runner
- `.lute/`: the setup, rename, check and publish scripts
