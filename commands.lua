print("commands.lua loaded")

SLASH_ADDONTEST1 = "/test"

SlashCmdList["ADDONTEST"] = function(msg)
    if RunTest then
        RunTest()
    else
        print("RunTest not found")
    end
end
