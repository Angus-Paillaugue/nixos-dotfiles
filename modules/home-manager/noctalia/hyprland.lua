local mainMod = "SUPER"

hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
end)

hl.bind(mainMod .. "+ SUPER_L", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"), { release = true })
hl.bind(mainMod .. "+ comma", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
hl.bind(mainMod .. "+ I", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"))
-- Lock session
hl.bind(mainMod .. "+L", hl.dsp.exec_cmd("noctalia msg session lock"))
-- Clipboard history
hl.bind(mainMod .. "+ V", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"))


-- Rules
hl.window_rule({
  match = { class = "dev.noctalia.Noctalia" },
  float = true,
  size = { 1080, 920 },
})
hl.layer_rule({
  name = "noctalia",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})