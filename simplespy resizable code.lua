loadstring(game:HttpGet("https://github.com/exxtremestuffs/SimpleSpySource/raw/master/SimpleSpy.lua"))()
-- Forces the standard SimpleSpy interface to accept touch drags on Android
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- Find the SimpleSpy window in hidden game files
local spyGui = CoreGui:FindFirstChild("SimpleSpy2") or CoreGui:FindFirstChild("SimpleSpy")
local dragFrame = spyGui and spyGui:FindFirstChild("Background")

if dragFrame then
    local dragging, dragInput, dragStart, startPos

    -- Tracks when your finger touches down on the menu
    dragFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = dragFrame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    -- Tracks when your finger changes position on the screen
    dragFrame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)

    -- Updates the window placement live as you drag
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            dragFrame.Position = UDim2.new(
                startPos.X.Scale, 
                startPos.X.Offset + delta.X, 
                startPos.Y.Scale, 
                startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    print("SimpleSpy is now draggable!")
else
    print("SimpleSpy interface not found. Make sure SimpleSpy is running first.")
end
