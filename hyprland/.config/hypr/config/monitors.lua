-- Monitor wiki https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Example: output can be found with hyprctl monitors. Edit variables.lua for the monitor outputs instead of here directly
-- hl.monitor({
--     output    = MONITOR1,
--     mode      = "1920x1080@60",
--     position  = "0x0",
--     scale     = "1",
-- })


hl.monitor({ -- placed at the left
    output   = "DP-1",            
    mode     = "1920x1080@99.93", 
    position = "0x0",             
    scale    = 1,
})

hl.monitor({ -- placed at the left
    output   = "HDMI-A-1",            
    mode     = "1920x1080@99.93", 
    position = "0x0",             
    scale    = 1,
})

hl.monitor({  -- primary screen at right side
    output   = "eDP-1",  
    mode     = "1920x1200@60",
    position = "1920x0",          -- Places eDP-1 on the right, starting exactly where DP-1 ends
    scale    = 1.07,
})

hl.monitor({
    output   = "desc:BNQ BenQ PJ 0x00000001",
    mode     = "1280x800@59.81",
    position = "auto",
    scale    = 1,
    mirror   = "eDP-1",
})