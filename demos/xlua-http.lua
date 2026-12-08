-- Run with xlua. Click the window or request /status/ to change its colors.
local fenster = require("fenster")
local port = tonumber(arg[1]) or 18085
local w <close> = fenster.open(160, 96, "xlua - HTTP and pixels", 4, 30)
local frame, requests, clicks = 0, 0, 0
local route = ba.create.dir("status")
route:setfunc(function(_ENV)
   requests = requests + 1
   response:setheader("Content-Type", "text/plain")
   response:write(string.format("frame=%d requests=%d clicks=%d\n", frame, requests, clicks))
   return true
end)
route:insert()
local listener = assert(ba.create.servcon(port, {intf = "127.0.0.1"}))
print(string.format("Open http://127.0.0.1:%d/status/ or click the window. Press Esc to quit.", port))

local wasDown = false
while w:loop() and not w.keys[27] do
   frame = frame + 1
   if w.mousedown and not wasDown then clicks = clicks + 1 end
   wasDown = w.mousedown
   w:clear(fenster.rgb(22, 35, 50))
   local x = frame % (w.width - 16)
   local color = fenster.rgb(70 + clicks % 6 * 28, 120 + requests % 5 * 26, 220)
   for y = 36, 59 do
      for dx = 0, 15 do w:set(x + dx, y, color) end
   end
end
listener:close()
