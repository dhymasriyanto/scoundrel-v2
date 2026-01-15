local Button = require("components.Button")

local btn

function love.load()
	btn = Button:new(100, 100, 500, 300, nil, nil, nil, nil, nil, "TEST")
end

function love.update(dt)
	local x, y = love.mouse.getPosition()

	btn.hover = btn:isInside(x, y)

	btn:update(dt)
end

function love.draw()
	btn:draw()
end

function love.mousepressed(x, y, button)
	if (button == 1 and btn:isInside(x, y)) then
		print('tekan')
		-- btn:clicked()
	end
end

function love.mousereleased(x, y, button, istouch, presses)
	if (button == 1 and btn:isInside(x,y)) then
		print('lepas')
	end
end