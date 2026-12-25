-- ================================================
-- wget https://raw.githubusercontent.com/GeneralMine/CC/main/refuelAll.lua
-- ================================================

-- ================================================
-- CC:Tweaked - Refuel using all fuel items in the turtle's inventory.
-- ================================================
-- Refuel the turtle using all fuel items in its inventory. This script will iterate through each slot in the turtle's inventory, check if the item is a valid fuel source, and use it to refuel the turtle until it reaches its maximum fuel capacity or runs out of fuel items.
-- ================================================

local function refuelAll()
    local maxFuel = turtle.getFuelLimit()
    local currentFuel = turtle.getFuelLevel()

    for slot = 1, 16 do
        turtle.select(slot)
        local itemDetail = turtle.getItemDetail()

        if itemDetail then
            local isFuel = turtle.refuel(0) -- Check if the item is a valid fuel source without consuming it

            if isFuel then
                local refueled = turtle.refuel(64) -- Consume one unit of the fuel item
                if refueled then
                    currentFuel = turtle.getFuelLevel()

                    print("Refueled with " .. itemDetail.name .. ". Current fuel level: " .. currentFuel)

                    if currentFuel >= maxFuel then
                        print("Turtle is fully refueled.")
                        return
                    end
                end
            end
        end
    end

    print("Finished refueling. Current fuel level: " .. currentFuel)
end

refuelAll()