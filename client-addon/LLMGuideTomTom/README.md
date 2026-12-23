# LLM Guide TomTom companion

Client-side companion addon for the AzerothCore 3.3.5a fork of
[mod-llm-guide](https://github.com/NitzerSmeg/mod-llm-guide).

## Requirements

- World of Warcraft 3.3.5a client (Interface 30300)
- TomTom version compatible with the 3.3.5a client
- The server module built from branch `feature/tomtom-auto-waypoints`

## Install

Copy the `LLMGuideTomTom` folder into
`Interface/AddOns/LLMGuideTomTom`, enable it at character select, and ensure
TomTom is enabled.

On the server, set:

```ini
LLMGuide.AutoWaypoint = 1
```

Restart worldserver after changing the server configuration.

## Behavior

When Azeroth Guide answers with a primary NPC destination backed by a
successful game-database lookup, it can include structured map ID and map
percentage coordinates. The server validates those values and emits a
system message consumed by this addon. The addon removes the previous
Azeroth Guide waypoint and creates the new TomTom waypoint, including
destinations on other maps.

No waypoint is created when the lookup has no usable map coordinates or
when the answer does not preserve the exact lookup marker. Set
`LLMGuide.AutoWaypoint = 0` to disable server-side waypoint emission.

The marker uses the 3.3.5-era TomTom API
`TomTom:AddMFWaypoint(mapId, floor, x, y, opts)`; coordinates are converted
from percentages to normalized 0..1 values.
