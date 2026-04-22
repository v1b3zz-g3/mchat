local L0_1, L1_1, L2_1
chatOpen = false
cursorOpen = false
chatLoaded = false
L0_1 = RegisterNetEvent
L1_1 = "mChat:PlayTagSound"
L0_1(L1_1)
L0_1 = RegisterNetEvent
L1_1 = "mChat:ToggleCustomChatAccess"
L0_1(L1_1)
Core = nil
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2
  L0_2 = Config
  L1_2 = GetCore
  L1_2, L2_2 = L1_2()
  L0_2.Framework = L2_2
  Core = L1_2
end
L0_1(L1_1)
function L0_1()
  local L0_2, L1_2
  L0_2 = GetClockHours
  L0_2 = L0_2()
  if L0_2 >= 21 or L0_2 <= 5 then
    L1_2 = true
    return L1_2
  end
  L1_2 = false
  return L1_2
end
IsNight = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = IsNight
  L0_2 = L0_2()
  L1_2 = false
  L2_2 = lastState
  if L2_2 ~= L0_2 then
    L1_2 = true
  end
  if L1_2 then
    L2_2 = SendNUIMessage
    L3_2 = {}
    L3_2.action = "IS_NIGHT"
    L3_2.payload = L0_2
    L2_2(L3_2)
  end
  lastState = L0_2
end
CheckOverlayShouldChange = L0_1
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2
  while true do
    L0_2 = Wait
    L1_2 = 1000
    L0_2(L1_2)
    L0_2 = chatOpen
    if L0_2 then
      L0_2 = CheckOverlayShouldChange
      L0_2()
    end
  end
end
L0_1(L1_1)
L0_1 = AddEventHandler
L1_1 = "mChat:ToggleCustomChatAccess"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "TOGGLE_CUSTOM_CHAT_TAB"
  L2_2.payload = A0_2
  L1_2(L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = AddEventHandler
L1_1 = "mChat:PlayTagSound"
function L2_1()
  local L0_2, L1_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "PLAY_TAG_SOUND"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "loaded"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = chatLoaded
  if L2_2 then
    L2_2 = A1_2
    L3_2 = "ok"
    L2_2(L3_2)
    return
  end
  L2_2 = TriggerServerEvent
  L3_2 = "chat:init"
  L2_2(L3_2)
  L2_2 = refreshCommands
  L2_2()
  chatLoaded = true
  L2_2 = A1_2
  L3_2 = "ok"
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = CreateThread
function L1_1()
  local L0_2, L1_2, L2_2
  while true do
    L0_2 = Wait
    L1_2 = 1000
    L0_2(L1_2)
    L0_2 = NetworkIsSessionStarted
    L0_2 = L0_2()
    if L0_2 then
      L0_2 = SendNUIMessage
      L1_2 = {}
      L1_2.action = "CHAT_LOADED"
      L2_2 = GetCurrentResourceName
      L2_2 = L2_2()
      L1_2.payload = L2_2
      L0_2(L1_2)
      L0_2 = chatLoaded
      if L0_2 then
        L0_2 = LoadTags
        L0_2()
        L0_2 = ShowId
        L0_2()
        L0_2 = LoadLogo
        L0_2()
        L0_2 = Wait
        L1_2 = 1000
        L0_2(L1_2)
        L0_2 = LoadBlacklistedWords
        L0_2()
        return
      end
    end
  end
end
L0_1(L1_1)
function L0_1()
  local L0_2, L1_2, L2_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "SET_LOGO"
  L2_2 = Config
  L2_2 = L2_2.SettingsLogo
  L1_2.payload = L2_2
  L0_2(L1_2)
end
LoadLogo = L0_1
function L0_1()
  local L0_2, L1_2, L2_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "SHOW_ID"
  L2_2 = Config
  L2_2 = L2_2.ShowID
  L1_2.payload = L2_2
  L0_2(L1_2)
end
ShowId = L0_1
function L0_1()
  local L0_2, L1_2, L2_2
  L0_2 = SendNUIMessage
  L1_2 = {}
  L1_2.action = "SET_BLACKLISTEDWORDS"
  L2_2 = Config
  L2_2 = L2_2.BlacklistedWords
  L1_2.payload = L2_2
  L0_2(L1_2)
end
LoadBlacklistedWords = L0_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = Config
  L2_2 = L2_2.Tags
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = {}
    L0_2[L5_2] = L7_2
    L7_2 = pairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    for L11_2, L12_2 in L7_2, L8_2, L9_2, L10_2 do
      if "members" ~= L11_2 then
        L13_2 = L0_2[L5_2]
        L13_2[L11_2] = L12_2
      end
    end
  end
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "SET_TAGS"
  L2_2.payload = L0_2
  L1_2(L2_2)
end
LoadTags = L0_1
L0_1 = RegisterNUICallback
L1_1 = "close"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = ToggleChat
  L3_2 = false
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = "ok"
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNUICallback
L1_1 = "toggleCursor"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = chatOpen
  if L2_2 then
    L2_2 = ToggleCursor
    L3_2 = cursorOpen
    L3_2 = not L3_2
    L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = "ok"
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = SetNuiFocus
  L2_2 = chatOpen
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  cursorOpen = A0_2
end
ToggleCursor = L0_1
function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = SendNUIMessage
  L2_2 = {}
  L2_2.action = "TOGGLE_CHAT"
  L2_2.payload = A0_2
  L1_2(L2_2)
  chatOpen = A0_2
  L1_2 = ToggleTypingIndicator
  L1_2()
  L1_2 = ToggleCursor
  L2_2 = false
  L1_2(L2_2)
end
ToggleChat = L0_1
function L0_1()
  local L0_2, L1_2
  L0_2 = Config
  L0_2 = L0_2.EnableTypingIndicator
  if L0_2 then
    L0_2 = chatOpen
    if L0_2 then
      L0_2 = TriggerEvent
      L1_2 = "mChat:OnChatOpen"
      L0_2(L1_2)
    else
      L0_2 = TriggerEvent
      L1_2 = "mChat:OnChatClose"
      L0_2(L1_2)
    end
  end
end
ToggleTypingIndicator = L0_1
L0_1 = RegisterCommand
L1_1 = "clear"
function L2_1()
  local L0_2, L1_2
  L0_2 = TriggerEvent
  L1_2 = "chat:clear"
  L0_2(L1_2)
end
L0_1(L1_1, L2_1)
