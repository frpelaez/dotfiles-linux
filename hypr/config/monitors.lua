-- Montior wiki https://wiki.hypr.land/Configuring/Basics/Monitors/

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

hl.monitor({
	output = "eDP-1",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

-- hl.monitor({
-- 	output = "eDP-1",
-- 	mode = "preferred",
-- 	position = "auto",
-- 	scale = "auto",
-- 	disabled = false,
-- })

--
-- -- Dynamically disable eDP-1 when HDMI-A-1 is connected
-- hl.on("monitor.added", function(m)
-- 	if m.name == "HDMI-A-1" then
-- 		hl.monitor({ output = "eDP-1", disabled = true })
-- 	end
-- end)
