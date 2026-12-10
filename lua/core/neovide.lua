local font_size = ":h10"
-- Controls the font used by Neovide.
if vim.g.have_nerd_font then
  vim.o.guifont = "JetBrainsMono Nerd Font" .. font_size
  -- vim.o.guifont = "Lilex Nerd Font" .. font_size
  -- vim.o.guifont = "0xProto Nerd Font" .. font_size
  -- vim.o.guifont = "GoMono Nerd Font" .. font_size
  -- vim.o.guifont = "Hack Nerd Font" .. font_size
else
  vim.o.guifont = "Ubuntu Mono" .. font_size
end

-- Controls spacing between lines, may also be negative.
vim.opt.linespace = 0

-- Controls the space between the window border and the actual Neovim, which is filled with the background color instead.
vim.g.neovide_scale_factor = 1.0
vim.g.neovide_padding_top = 0
vim.g.neovide_padding_bottom = 0
vim.g.neovide_padding_right = 0
vim.g.neovide_padding_left = 0

-- macOS only
-- vim.g.neovide_window_blurred = true

-- Setting vim.g.neovide_window_blurred toggles the window blur state.
-- The blurred level respects the vim.g.neovide_transparency value between 0.0 and 1.0.
vim.g.neovide_floating_blur_amount_x = 2.0
vim.g.neovide_floating_blur_amount_y = 2.0

-- Setting vim.g.neovide_floating_blur_amount_x and vim.g.neovide_floating_blur_amount_y controls
-- the blur radius on the respective axis for floating windows.
vim.g.neovide_floating_shadow = true
vim.g.neovide_floating_z_height = 10
vim.g.neovide_light_angle_degrees = 45
vim.g.neovide_light_radius = 5

-- Setting g:neovide_floating_shadow to false will disable the shadow borders for floating windows.
-- The other variables configure the shadow in various ways:
-- vim.opt.neovide_floating_z_height sets the virtual height of the floating window from the ground plane
-- vim.opt.neovide_light_angle_degrees sets the angle from the screen normal of the casting light
-- vim.opt.neovide_light_radius sets the radius of the casting light
vim.g.neovide_opacity = 1.0

-- Draw a grey border around opaque windows only.
vim.g.neovide_show_border = true

-- Sets how long the scroll animation takes to complete, measured in seconds.
-- Note that the timing is not completely accurate and might depend slightly
-- on have far you scroll, so experimenting is encouraged in order to tune it
-- to your liking.
vim.g.neovide_scroll_animation_length = 0.05

-- When scrolling more than one screen at a time, only this many lines at the
-- end of the scroll action will be animated. Set it to 0 to snap to the final
-- position without any animation, or to something big like 9999 to always
-- scroll the whole screen, much like Neovide <= 0.10.4 did.
vim.g.neovide_scroll_animation_far_lines = 1

-- By setting this to v:true, the mouse will be hidden as soon as you start typing.
-- This setting only affects the mouse if it is currently within the bounds of the
-- neovide window. Moving the mouse makes it visible again.
vim.g.neovide_hide_mouse_when_typing = false

-- Setting g:neovide_underline_stroke_scale to a floating point will increase or
-- decrease the stroke width of the underlines (including undercurl, underdash, etc.).
-- If the scaled strok width is less than 1, it is clamped to 1 to prevent strange aliasing.
-- Note: This is currently glitchy if the scale is too large, and leads to some underlines
-- being clipped by the line of text below.
vim.g.neovide_underline_stroke_scale = 1.0

-- Set the background option when Neovide starts. Possible values: light, dark, auto.
-- On systems that support it, auto will mirror the system theme, and will update background
-- when the system theme changes.
vim.g.neovide_theme = "dark"

-- Neovide uses some highlight groups for detecting the border of the windows, when scrolling.
-- This detection is not perfect due to some limitations of Neovim, it only returns the final
-- highlight groups for linked highlights. This option unlinks those highlight groups after the
-- color scheme is loaded to make Neovide detect them properly. If this causes other problems,
-- you can set this option to false.
vim.g.neovide_unlink_border_highlights = true

-- Setting vim.g.neovide_refresh_rate to a positive integer will set the refresh rate of the app.
-- This is limited by the refresh rate of your physical hardware, but can be lowered to increase battery life.
-- This setting is only effective when not using vsync, for example by passing --no-vsync on the commandline.
vim.g.neovide_refresh_rate = 165

-- Setting g:neovide_refresh_rate_idle to a positive integer will set the refresh rate of the app
-- when it is not in focus. This might not have an effect on every platform (e.g. Wayland).
vim.g.neovide_refresh_rate_idle = 30

-- Setting g:neovide_no_idle to a boolean value will force neovide to redraw all the time.
-- This can be a quick hack if animations appear to stop too early.
vim.g.neovide_no_idle = true

-- If set to true, quitting while having unsaved changes will require confirmation. Enabled by default.
vim.g.neovide_confirm_quit = true

-- Setting vim.g.neovide_fullscreen to a boolean value will set whether the app should take up the entire
-- screen. This uses the so called "windowed fullscreen" mode that is sometimes used in games which want
-- quick window switching.
vim.g.neovide_fullscreen = false

-- Setting vim.g.neovide_remember_window_size to a boolean value will determine whether the window size
-- from the previous session or the default size will be used on startup. The commandline option --size
-- will take priority over this value.
vim.g.neovide_remember_window_size = true

-- Setting this to v:true enables the profiler, which shows a frametime graph in the upper left corner.
vim.g.neovide_profiler = false

-- Interprets Alt + whatever actually as <M-whatever>, instead of sending the actual special character to Neovim.
vim.g.neovide_input_macos_alt_is_meta = false

-- This lets you disable the IME input.
vim.g.neovide_input_ime = false

-- Setting vim.g.neovide_touch_deadzone to a value equal or higher than 0.0 will set how many pixels the finger must
-- move away from the start position when tapping on the screen for the to ch to be interpreted as a scroll gesture.
-- If the finger stayed in that area once lifted or the drag timeout happened, however, the touch will be interpreted
-- as tap gesture and the cursor will move there. A value lower than 0.0 will cause this feature to be disabled and
-- all touch events will be interpreted as scroll gesture.
vim.g.neovide_touch_deadzone = 6.0

-- Setting vim.g.neovide_touch_drag_timeout will affect how many seconds the cursor has to stay inside vim.g.neovide_touch_deadzone
-- in order to begin "dragging" Once started, the finger can be moved to another position in order to form a visual selection.
-- If this happens too often accidentally to you, set this to a higher value like 0.3 or 0.7.
vim.g.neovide_touch_drag_timeout = 0.17

-- Setting vim.g.neovide_cursor_animation_length determines the time it takes for the cursor to complete it's animation
-- in seconds. Set to 0 to disable.
vim.g.neovide_cursor_animation_length = 0.20

-- Setting vim.g.neovide_cursor_trail_size determines how much the trail of the cursor lags behind the front edge.
vim.g.neovide_cursor_trail_size = 0.40

-- Enables or disables antialiasing of the cursor quad. Disabling may fix some cursor visual issues.
vim.g.neovide_cursor_antialiasing = true

-- If disabled, when in insert mode (mostly through i or a), the cursor will move like in other programs and immediately
-- jump to its new position.
vim.g.neovide_cursor_animate_in_insert_mode = true

-- If disabled, the switch from editor window to command line is non-animated, and the cursor jumps between command
-- line and editor window immediately. Does not influence animation inside of the command line.
vim.g.neovide_cursor_animate_command_line = true

-- Specify cursor outline width in ems. You probably want this to be a positive value less than 0.5. If the value is <=0
-- then the cursor will be invisible. This setting takes effect when the editor window is unfocused, at which time a block
-- cursor will be rendered as an outline instead of as a full rectangle.
vim.g.neovide_cursor_unfocused_outline_width = 0.125

-- If enabled, the cursor will smoothly animate the transition between the cursor's on and off state. The built in guicursor
-- neovim option needs to be configured to enable blinking by having a value set for both blinkoff, blinkon and blinkwait for
-- this setting to apply.
vim.g.neovide_cursor_smooth_blink = true

-- The default, no particles at all.
-- Options:
-- 'railgun'
-- 'torpedo'
-- 'pixiedust'
-- 'sonicboom'
-- 'ripple'
-- 'wireframe'
vim.g.neovide_cursor_vfx_mode = nil

-- Sets the transparency of the generated particles.
vim.g.neovide_cursor_vfx_opacity = 200.0

-- Sets the amount of time the generated particles should survive.
vim.g.neovide_cursor_vfx_particle_lifetime = 1.2

-- Sets the number of generated particles.
vim.g.neovide_cursor_vfx_particle_density = 7.0

-- Sets the speed of particle movement.
vim.g.neovide_cursor_vfx_particle_speed = 10.0

-- Sets the mass movement of particles, or how individual each one acts. The higher the value,
-- the less particles rotate in accordance to each other, the lower, the more line-wise all particles become.
vim.g.neovide_cursor_vfx_particle_phase = 1.5

-- Sets the velocity rotation speed of particles. The higher, the less particles actually move and look more
-- "nervous", the lower, the more it looks like a collapsing sine wave.
vim.g.neovide_cursor_vfx_particle_curl = 1.0

