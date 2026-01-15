local Button = {}
Button.__index = Button

local function clamp(value, min, max)
	return math.max(min, math.min(max, value))
end

function Button:new(x, y, width, height, colorR, colorG, colorB, roundX, roundY, text, textColorR, textColorG, textColorB)
	local btn = {
		x = x,
		y = y,
		width = width,
		height = height,
		color = {
			r = colorR or 240,
			g = colorG or 123,
			b = colorB or 50
		},
		roundX = roundX or 5,
		roundY = roundY or 5,
		text = text or "Button",
		textColor = {
			r = textColorR or 255,
			g = textColorG or 255,
			b = textColorB or 255
		},
		hover = false,
        hoverAmount = 0,
        clicked = false,
	}
	setmetatable(btn, Button)

	return btn
end

function Button:update(dt)
	if self.hover then
		self.hoverAmount = math.min(self.hoverAmount + dt * 8, 1)
	else
		self.hoverAmount = math.max(self.hoverAmount - dt * 8, 0)
	end
end

function Button:draw()
	local padding =  self.hoverAmount * 6

	if (self.hover) then
		love.graphics.setColor(
			love.math.colorFromBytes(
				clamp(self.color.r + self.hoverAmount * 20, 0, 255),
				clamp(self.color.g + self.hoverAmount * 20, 0, 255),
				clamp(self.color.b + self.hoverAmount * 20, 0, 255)
			)
		)
	else
		love.graphics.setColor(
			love.math.colorFromBytes(
				self.color.r,
				self.color.g,
				self.color.b
			)
		)
	end

	local drawX = self.x - padding
	local drawY = self.y - padding
	local drawW = self.width + padding * 2
	local drawH = self.height + padding * 2

	love.graphics.rectangle(
		"fill",
		drawX,
		drawY,
		drawW,
		drawH,
		self.roundX,
		self.roundY
	)

	love.graphics.setColor(
		love.math.colorFromBytes(
			self.textColor.r,
			self.textColor.g,
			self.textColor.b
		)
	)

	local font = love.graphics.getFont()

	local textWidth = font:getWidth(self.text)
	local textHeight = font:getHeight()

	local textX = drawX + (drawW - textWidth) / 2
	local textY = drawY + (drawH - textHeight) / 2

	love.graphics.print(self.text, textX, textY)
end

function Button:isInside(x, y)
	return ((x >= self.x and x <= self.x + self.width) and (y >= self.y and y <= self.y + self.height))
end

return Button
