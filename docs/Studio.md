# Studio guide

## Install from source

Use this route instead of importing the model. Two copies will run overlapping encounters.

1. Under ServerScriptService, create a Folder called RiftBeacon.
2. Add a ModuleScript named Raid. Replace its contents with src/Raid.lua.
3. Add a Script named Beacon. Replace its contents with examples/Beacon.server.lua.
4. Start Play. The target spawns at (0, 3, -12). Change beacon.Position for custom maps.

## Two-player verification

Start a local server with two players. Bring both within 12 studs of the block. Have A strike, then B within two seconds. Expect 105 HP remaining. Alternate every second until the target turns gray. Both players should gain one shard. Leave the following round idle for 45 seconds and verify no extra shard is awarded.

## Tuning

Edit Raid.new(150, 45, time()) in Beacon to change HP and seconds. Change the cooldown, combo window and damage in Raid:hit. Keep the expected values in tests/run.lua synchronized with any rule changes.
