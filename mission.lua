-- Sensitive tactical payload script (Encrypted at rest)
local waypoint_latitude = 6.1311
local waypoint_longitude = 1.2228

function get_sensitive_target()
    print("[LUA] Calculating secure trajectory path to objective coordinates...")
    return waypoint_latitude, waypoint_longitude
end

get_sensitive_target()
