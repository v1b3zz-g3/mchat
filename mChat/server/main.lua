local L0_1, L1_1, L2_1
Core = nil
L0_1 = {}
lastJobs = L0_1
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
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  if nil == L1_2 then
    L2_2 = ipairs
    L3_2 = GetPlayerIdentifiers
    L4_2 = A0_2
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2(L4_2)
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = string
      L8_2 = L8_2.match
      L9_2 = L7_2
      L10_2 = "license:"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L1_2 = L7_2
        break
      end
    end
  end
  return L1_2
end
GetLicense = L0_1
function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = CheckPlayerJob
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = CheckIsAdmin
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = Config
  L5_2 = L5_2.Tags
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = {}
    if A1_2 == L8_2 and (L2_2 or L3_2) then
      L11_2 = pairs
      L12_2 = GetPlayers
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2()
      L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      for L15_2, L16_2 in L11_2, L12_2, L13_2, L14_2 do
        L17_2 = tonumber
        L18_2 = L16_2
        L17_2 = L17_2(L18_2)
        L16_2 = L17_2
        L17_2 = CheckPlayerJob
        L18_2 = L16_2
        L17_2 = L17_2(L18_2)
        L18_2 = CheckIsAdmin
        L19_2 = L16_2
        L18_2 = L18_2(L19_2)
        if L17_2 then
          L19_2 = L17_2[2]
        end
        if L19_2 == A1_2 or L18_2 and "admin" == A1_2 then
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L10_2
          L21_2 = L16_2
          L19_2(L20_2, L21_2)
        end
      end
      L11_2 = #L10_2
      if L11_2 > 0 then
        return L10_2
      end
    end
  end
  L4_2 = false
  return L4_2
end
CheckIsPrivateChannel = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L1_2[L8_2]
    if not L9_2 then
      L9_2 = #L2_2
      L9_2 = L9_2 + 1
      L2_2[L9_2] = L8_2
      L1_2[L8_2] = true
    end
  end
  return L2_2
end
RemoveDuplicate = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = pairs
  L2_2 = GetPlayers
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L2_2()
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = tonumber
    L8_2 = A0_2
    L7_2 = L7_2(L8_2)
    L8_2 = tonumber
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L1_2 = false
  return L1_2
end
IsSourceOnline = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = string
  L2_2 = L2_2.gmatch
  L3_2 = A0_2
  L4_2 = "@(%d*)"
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2)
  for L6_2 in L2_2, L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  return L1_2
end
CheckIsReply = L0_1
L0_1 = RegisterServerEvent
L1_1 = "mChat:SyncTypingIndicator"
L0_1(L1_1)
L0_1 = AddEventHandler
L1_1 = "mChat:SyncTypingIndicator"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = source
  L2_2 = Config
  L2_2 = L2_2.EnableTypingIndicator
  if L2_2 then
    L2_2 = TriggerClientEvent
    L3_2 = "mChat:SyncTypingIndicator"
    L4_2 = -1
    L5_2 = L1_2
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end
L0_1(L1_1, L2_1)
