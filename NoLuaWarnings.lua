local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_LOGIN")

local function DisableUIErrors()
  if UIErrorsFrame then
    -- Stoppa standardflödet av UI error-meddelanden
    UIErrorsFrame:UnregisterEvent("UI_ERROR_MESSAGE")
    UIErrorsFrame:UnregisterEvent("UI_INFO_MESSAGE")
    UIErrorsFrame:Hide()
  end
end

local function DisableScriptErrors()
  -- Stänger av Lua script error popups (stack traces)
  if SetCVar then
    SetCVar("scriptErrors", 0)
  end
end

f:SetScript("OnEvent", function()
  DisableUIErrors()
  DisableScriptErrors()
end)
