-- Input configuration

hl.config({
    input = {
        follow_mouse = 1,
        sensitivity = 0.5,
        natural_scroll = false,
        touchpad = {
            natural_scroll = true,
        },
    },
})

local volume_gesture = function(change)
    local step = math.abs(change) * 0.15
    local sign = change < 0 and "-" or "+"
    hl.exec_cmd(string.format("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ %.2f%%%s", step, sign))
end

hl.gesture({
    fingers = 4,
    direction = "vertical",
    action = {
        start = function(e)
            volume_gesture(-e.delta.y)
        end,
        update = function(e)
            volume_gesture(-e.delta.y)
        end,
    },
})

hl.gesture({
    fingers = 4,
    direction = "right",
    action = function()
        hl.exec_cmd("playerctl next")
    end,
})

hl.gesture({
    fingers = 4,
    direction = "left",
    action = function()
        hl.exec_cmd("playerctl previous")
    end,
})

hl.gesture({
    fingers = 4,
    direction = "pinch", -- Pinch inward to pause/play -- spread 4 fingers and then bring them to the center
    action = function()
        hl.exec_cmd("playerctl play-pause --all-players")
    end,
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down",       action = "close" })
hl.gesture({ 
    fingers = 3, 
    direction = "up", 
    action = function() 
        hl.dispatch(hl.dsp.window.fullscreen({ mode = 1 })) 
    end 
})

