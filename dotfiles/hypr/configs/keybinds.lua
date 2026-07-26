hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + S", hl.dsp.exec_cmd(menu))

hl.bind("CTRL + ALT + S", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind("CTRL + ALT + Q", hl.dsp.exec_cmd("shutdown now"))

hl.bind("SUPER + A", hl.dsp.window.fullscreen("maximized", "toggle"))
hl.bind("SUPER + SPACE", hl.dsp.window.float({ action = "toggle" }))

hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))

hl.bind("SUPER + L", hl.dsp.exec_cmd([[
bash -c '
current=$(hyprctl getoption general.layout | grep -oP "str: \K.*")

if [ "$current" = "scrolling" ]; then
    hyprctl eval '\''hl.config({ general = { layout = "dwindle" } })'\''
else
    hyprctl eval '\''hl.config({ general = { layout = "scrolling" } })'\''
fi
'
]]))

hl.bind("SUPER + SHIFT + M", function()
    hl.monitor({
        output = "eDP-1",
        disabled = true,
    })
end)

hl.bind("SUPER + left",  hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",    hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down",  hl.dsp.focus({ direction = "down" }))

hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.bring_to_top())
end)

for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind("SUPER + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind("SUPER + U",         hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + U", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind("switch:on:Lid Switch", function()
    hl.monitor({
        output = "eDP-1",
        disabled = true,
    })
end)

hl.bind("switch:off:Lid Switch", function()
    hl.monitor({
        output = "eDP-1",
        mode = "preferred",
        position = "auto",
        scale = "1.6",
        disabled = false,
    })
end)