local mainMod = "SUPER"

hl.on("hyprland.start", function()
  hl.exec_cmd("serpantinumd start")
end)

hl.bind(mainMod .. "+ SUPER_L", hl.dsp.exec_cmd("serpantinum msg toggle launcher"), { release = true })
hl.bind(mainMod .. "+ comma", hl.dsp.exec_cmd("serpantinum msg toggle settings"))
hl.bind(mainMod .. "+ I", hl.dsp.exec_cmd("serpantinum msg toggle settings"))

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("serpantinum volume raise"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("serpantinum volume lower"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("serpantinum volume mute-toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("serpantinum brightness raise"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("serpantinum brightness lower"))

hl.bind(mainMod .. "+L", hl.dsp.exec_cmd("serpantinum lock"))

hl.bind(mainMod .. "+ V", hl.dsp.exec_cmd("serpantinum msg toggle clipboard"))

-- Screenshot
hl.bind("Print", hl.dsp.exec_cmd("serpantinum screenshot"))
