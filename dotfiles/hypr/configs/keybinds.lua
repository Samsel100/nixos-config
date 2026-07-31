hl.bind("SUPER + TAB", hl.dsp.exec_cmd("qs ipc -c overview call overview toggle"))
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + E", hl.dsp.exec_cmd(fileManager))
hl.bind("SUPER + B", hl.dsp.exec_cmd(browser))
hl.bind("SUPER + S", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center system"))
hl.bind("SUPER + R", hl.dsp.exec_cmd("noctalia msg panel-toggle yuuto/calculator:panel"))

hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("noctalia msg screenshot-region"))

hl.bind("CTRL + ALT + S", hl.dsp.exec_cmd("systemctl suspend"))
hl.bind("CTRL + ALT + Q", hl.dsp.exec_cmd("shutdown now"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd("noctalia msg session lock"))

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

hl.bind("SUPER + SHIFT + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true}), { repeating = true })
hl.bind("SUPER + SHIFT + left", hl.dsp.window.resize({ x = -100, y = 0, relative = true}), { repeating = true })
hl.bind("SUPER + SHIFT + up", hl.dsp.window.resize({ x = 0, y = -100, relative = true}), { repeating = true })
hl.bind("SUPER + SHIFT + down", hl.dsp.window.resize({ x = 0, y = 100, relative = true}), { repeating = true })

hl.bind("SUPER + CTRL + right", hl.dsp.window.swap({direction = "right"}))
hl.bind("SUPER + CTRL + left", hl.dsp.window.swap({direction = "left"}))
hl.bind("SUPER + CTRL + up", hl.dsp.window.swap({direction = "up"}))
hl.bind("SUPER + CTRL + down", hl.dsp.window.swap({direction = "down"}))

hl.bind("ALT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher"))

for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind("SUPER + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind("SUPER + grave",         hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + grave", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

local ipc = "noctalia msg "

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"), { repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"), { repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), { repeating = true })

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