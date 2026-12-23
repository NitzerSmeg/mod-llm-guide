-- LLM Guide TomTom companion addon for WoW 3.3.5a.
-- The server emits a private-to-addon system message after validating
-- structured NPC lookup metadata. ChatFrame_AddMessageEventFilter consumes it.

local previousWaypoint
local PREFIX = "AGWAYPOINT|"

local function HandleWaypoint(message)
    local mapId, x, y, title = message:match(
        "^AGWAYPOINT|(%d+)|([%d%.]+)|([%d%.]+)|(.+)$"
    )

    if not mapId then
        return false
    end

    mapId = tonumber(mapId)
    x = tonumber(x)
    y = tonumber(y)

    if not mapId or not x or not y or
       mapId > 10000 or x < 0 or x > 100 or y < 0 or y > 100 then
        return true
    end

    if not TomTom or type(TomTom.AddMFWaypoint) ~= "function" then
        DEFAULT_CHAT_FRAME:AddMessage(
            "|cffff6666Azeroth Guide:|r TomTom is not loaded; waypoint skipped."
        )
        return true
    end

    if previousWaypoint and TomTom.RemoveWaypoint then
        TomTom:RemoveWaypoint(previousWaypoint)
        previousWaypoint = nil
    end

    previousWaypoint = TomTom:AddMFWaypoint(
        mapId, nil, x / 100, y / 100,
        {
            title = "Azeroth Guide: " .. title,
            persistent = false,
            silent = false,
        }
    )

    if not previousWaypoint then
        DEFAULT_CHAT_FRAME:AddMessage(
            "|cffff6666Azeroth Guide:|r TomTom could not create that waypoint."
        )
    end

    return true
end

local function SystemMessageFilter(_, _, message, ...)
    if type(message) ~= "string" or not message:find(PREFIX, 1, true) then
        return false, message, ...
    end

    if HandleWaypoint(message) then
        return true
    end

    return false, message, ...
end

if ChatFrame_AddMessageEventFilter then
    ChatFrame_AddMessageEventFilter("CHAT_MSG_SYSTEM", SystemMessageFilter)
else
    DEFAULT_CHAT_FRAME:AddMessage(
        "|cffff6666LLM Guide TomTom:|r Chat message filters are unavailable."
    )
end
