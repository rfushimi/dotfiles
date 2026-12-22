hs = hs

hs.hotkey.bind({"cmd"}, "Escape", function ()
    hs.application.launchOrFocus("Google Chrome")
end)
hs.hotkey.bind({"cmd"}, "1", function ()
    hs.application.launchOrFocus("ChatGPT")
end)
hs.hotkey.bind({"cmd"}, "2", function ()
    hs.application.launchOrFocus("ChatGPT Web")
end)
hs.hotkey.bind({"cmd"}, "3", function ()
    hs.application.launchOrFocus("Duckie")
end)
hs.hotkey.bind({"cmd"}, "4", function ()
    hs.application.launchOrFocus("Google Gemini")
end)
hs.hotkey.bind({"cmd"}, "5", function ()
    hs.application.launchOrFocus("Google Chat")
end)
hs.hotkey.bind({"cmd"}, "6", function ()
    hs.application.launchOrFocus("Google Calendar")
end)
hs.hotkey.bind({"cmd"}, "`", function ()
    hs.application.launchOrFocus("iTerm")
end)

-- Draftbox: create a new draft note and open it instantly.
hs.hotkey.bind({"cmd"}, "7", function ()
    local code = hs.application.find("com.microsoft.VSCode")
    local target
    if code then
        for _, w in ipairs(code:allWindows()) do
            local title = w:title() or ""
            if title:find("Draftbox") then
                target = w
                break
            end
        end
    end

    if target then
        target:focus()
        hs.timer.doAfter(0.05, function()
            hs.eventtap.keyStroke({"cmd"}, "n", 0)
        end)
    else
        hs.task.new(os.getenv("HOME") .. "/.local/bin/draftnew", nil):start()
    end
end)

local window_management = require "modules.window_manager"

hs.hotkey.bind({"option"}, "Left", window_management.moveWindowLeft)
hs.hotkey.bind({"option"}, "Right", window_management.moveWindowRight)
hs.hotkey.bind({"option"}, "Up", window_management.maximizeWindow)
hs.hotkey.bind({"option"}, "Down", window_management.minimizeWindow)
hs.hotkey.bind({"option", "shift"}, "Left", window_management.moveWindowNextScreen)
hs.hotkey.bind({"option", "shift"}, "Right", window_management.moveWindowPrevScreen)
