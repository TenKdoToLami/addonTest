print("commands.lua loaded")

SLASH_ADDONTEST1 = "/test"
SlashCmdList["ADDONTEST"] = function(msg)
    PrintTestMessage()
end

SLASH_TESTMESSAGE1 = "/testmessage"
SlashCmdList["TESTMESSAGE"] = function(msg)
    SetTestMessage(msg)
end

SLASH_STARTTEST1 = "/starttestaddon"
SlashCmdList["STARTTEST"] = function()
    StartRepeating()
end

SLASH_STOPTEST1 = "/stoptestaddon"
SlashCmdList["STOPTEST"] = function()
    StopRepeating()
end
