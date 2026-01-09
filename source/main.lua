-- This is a stripped-down version of the starter template by SquidGod.
-- =============================================================

-- Importing libraries used for drawCircleAtPoint and crankIndicator
import "CoreLibs/graphics"
import "CoreLibs/ui"

-- Localizing commonly used globals
local pd <const> = playdate
local gfx <const> = playdate.graphics

local latestASCIICode = string.byte("A")
local name = ""
local counter = 0

print(latestASCIICode)
print(string.char(latestASCIICode))

-- playdate.update function is required in every project!
function playdate.update()
    -- Clear screen
    gfx.clear()

    -- add stuff here!
    counter = counter + 1
    if counter % 10 >= 5 then
        gfx.drawText(name..string.char(latestASCIICode), 100, 120)
    else
        gfx.drawText(name, 100, 120)
    end
end

function playdate.upButtonDown()
    -- make the letter go up by one.
    latestASCIICode = latestASCIICode + 1
    
    if latestASCIICode > string.byte("Z") then
        latestASCIICode = string.byte("A")
    end
    print(string.char(latestASCIICode))
end

function playdate.downButtonDown()
    -- make the letter go down by one.
    latestASCIICode = latestASCIICode - 1
    if latestASCIICode < string.byte("A") then
        latestASCIICode = string.byte("Z")
    end
    print(string.char(latestASCIICode))
end

function playdate.AButtonDown()
    -- add the latestASCIICode to the name.
    name = name..string.char(latestASCIICode)
end

