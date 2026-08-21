-- =========================
-- SETTINGS
-- =========================

hs.window.animationDuration = 0

local hyper = { "cmd", "alt", "ctrl" }
local gridSize = "16x2"
local gridMargins = { 0, 0 }

hs.grid.setGrid(gridSize)
hs.grid.setMargins(gridMargins)

-- =========================
-- HELPERS
-- =========================

local function focusedWindow()
	return hs.window.focusedWindow()
end

local function withWindow(fn)
	local win = focusedWindow()
	if win then
		fn(win)
	end
end

local function setVerticalFrame(win, y, h)
	local screenFrame = win:screen():frame()
	local f = win:frame()

	win:setFrameInScreenBounds({
		x = f.x,
		y = y,
		w = f.w,
		h = h,
	})
end

-- =========================
-- GRID CONTROLS
-- =========================

hs.hotkey.bind(hyper, "G", function()
	withWindow(function(win)
		hs.grid.snap(win)
		hs.grid.show(win)
	end)
end)

hs.hotkey.bind(hyper, "S", function()
	withWindow(function(win)
		hs.grid.snap(win)
	end)
end)

hs.hotkey.bind(hyper, "Left", function()
	withWindow(function(win)
		hs.grid.pushWindowLeft(win)
	end)
end)

hs.hotkey.bind(hyper, "Right", function()
	withWindow(function(win)
		hs.grid.pushWindowRight(win)
	end)
end)

-- =========================
-- VERTICAL RESIZE
-- =========================

hs.hotkey.bind(hyper, hs.keycodes.map.up, function()
	withWindow(function(win)
		local screenFrame = win:screen():frame()
		setVerticalFrame(win, screenFrame.y, screenFrame.h / 2)
	end)
end)

hs.hotkey.bind(hyper, hs.keycodes.map.down, function()
	withWindow(function(win)
		local screenFrame = win:screen():frame()
		setVerticalFrame(win, screenFrame.y + screenFrame.h / 2, screenFrame.h / 2)
	end)
end)

hs.hotkey.bind(hyper, 44, function()
	withWindow(function(win)
		local screenFrame = win:screen():frame()
		setVerticalFrame(win, screenFrame.y, screenFrame.h)
	end)
end)

-- =========================
-- WIDTH RESIZE
-- =========================

hs.hotkey.bind(hyper, ".", function()
	withWindow(function(win)
		local cell = hs.grid.get(win)
		local grid = hs.grid.getGrid(win:screen())

		if cell.x + cell.w < grid.w then
			cell.w = cell.w + 1
			hs.grid.set(win, cell)
		end
	end)
end)

hs.hotkey.bind(hyper, ",", function()
	withWindow(function(win)
		local cell = hs.grid.get(win)

		if cell.w > 1 then
			cell.w = cell.w - 1
			hs.grid.set(win, cell)
		end
	end)
end)

-- =========================
-- MOVE TO NEXT SCREEN
-- =========================

hs.hotkey.bind(hyper, "\\", function()
	withWindow(function(win)
		win:moveToScreen(win:screen():next())
	end)
end)
