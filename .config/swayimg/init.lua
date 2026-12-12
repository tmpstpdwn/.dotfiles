pcall(dofile, "/etc/xdg/swayimg/init.lua")

swayimg.text.font = "SauceCodePro Nerd Font"
swayimg.text.size = 16

local bg      = 0xff111111
local tile    = 0xff1c1c1c
local fg      = 0xff555555
local fg_hi   = 0xffc8c8c8
local green   = 0xff5a8a5a

swayimg.text.color      = fg_hi
swayimg.text.background = 0xcc111111
swayimg.text.shadow     = 0x00000000

swayimg.viewer.set_window_background(bg)
swayimg.viewer.mark_color = green
swayimg.slideshow.set_window_background(bg)

swayimg.gallery.window_color     = bg
swayimg.gallery.unselected_color = tile
swayimg.gallery.selected_color   = fg
