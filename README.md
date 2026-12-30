# ProjectDF-Framework

**Rift Beacon** · A cooperative raid starter for Roblox Studio

Two players can beat the beacon in six strikes. A solo player needs ten. The difference is timing — alternate attackers within two seconds to double the next hit.

| Encounter | Rules |
| --- | --- |
| Objective | Drain 150 HP in 45 seconds |
| Strike | 15 damage per hit, one second between hits per player |
| Link strike | 30 damage when a different player follows within two seconds |
| Victory | Each connected participant gets 50 XP and one shard |
| Reset | Five seconds after victory or timeout |

## Play the example

1. Open a fresh Baseplate in Roblox Studio. Insert [RiftBeacon.rbxmx](RiftBeacon.rbxmx) from file into ServerScriptService. Check that the imported folder contains Raid and Beacon.
2. Press Play. Walk to the glowing block near spawn and use the Strike prompt once a second. The block turns red at half health.
3. Check Output for hits and round results. Inspect your Player attributes for BeaconXP, BeaconLevel and BeaconShards. Two wins reach level 2.

For a manual installation or multiplayer test, see [Studio guide](docs/Studio.md).

## Use the module

Place [Raid](src/Raid.lua) beside a server Script as a ModuleScript named Raid.

```lua
local Raid = require(script.Parent.Raid)
local round = Raid.new(150, 45, time())
local damage, linked = round:hit(101, time())
print(damage, linked) -- 15, false
```

Call `round:tick(time())` regularly to expire idle rounds. A rejected hit returns nil and a reason. After victory, call `round:claim(userId, profile)` for each participant. Keep the same clock throughout. Only pass IDs and timestamps established on the server.

## Scope

Early prototype. The example uses a stationary target and session-only rewards. Leaving resets progress. There is no persistent inventory, matchmaking or enemy AI. Use a separate test place before integrating into a live experience.

[Contributing and tests](CONTRIBUTING.md) · [MIT license](LICENSE)
