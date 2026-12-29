-- Minima 2.0: metrics reader, GPU picker and widget resizer.
--
-- MetricsMode (Variables.inc): "Self" = Windows counters (default),
-- "HWiNFO" = read HWiNFO's gadget registry slots (fallback).
--
-- Mode option on the Script measure:
--   Read (default)  return a reading: native measure when Self, HWiNFO slot when HWiNFO
--   Active          1 = show dGPU (B), 0 = show iGPU (A)
--   Pick            return one of two other measures, chosen by a selector
--   Manage          disable the unused source measures for the current mode
--   None            no value; used only to host the Scale functions
--
-- Read options:
--   Native   native measure to read when MetricsMode=Self
--   Slots    number of mHwLabelN / mHwSensorN / mHwValueN sets   default 10
--   Labels   HWiNFO reading labels separated by | (priority order)
--   Sensor   sensor-name substrings separated by | (optional filter)
--   Clamp    upper limit (0 = none)                              default 0
--   Fallback measure to use when nothing usable was found (optional)
--
-- Active options:
--   ILoad, DLoad, DTemp   iGPU load, dGPU load, dGPU temp measures
--   IExists, DExists      optional 0/1 presence measures (Self mode)
--   Threshold             dGPU load (%) that counts as in use
--
-- Pick options:
--   Select   measure name; a value >= 1 picks B, otherwise A
--   A, B     measure names to pick from
--   TagA/B   text returned by Tag()   defaults iGPU / dGPU
--
-- Manage options:
--   Slots           number of HWiNFO registry slot sets
--   NativeMeasures  comma-separated native measure names
--
-- Functions for meters:
--   Num()   "37" or "--"          Temp()  "52 C" or "--"      Tag()  "iGPU"/"dGPU"
-- Functions for mouse actions:
--   ScaleBy(step)   ScaleTo(value)

local function trim(s)
  return (s:match('^%s*(.-)%s*$'))
end

local function splitList(s)
  local t = {}
  for item in s:gmatch('[^|]+') do
    item = trim(item):lower()
    if item ~= '' then t[#t + 1] = item end
  end
  return t
end

-- First number in a string; accepts "55", "55.5" and "55,5" (EU locale).
local function firstNumber(text)
  local num = text:match('%d+[%.,]?%d*')
  if not num then return nil end
  return tonumber((num:gsub(',', '.')))
end

local function measureValue(name)
  if name == nil or name == '' then return -1 end
  local m = SKIN:GetMeasure(name)
  if m then return m:GetValue() end
  return -1
end

local function getMetricsMode()
  local m = tostring(SKIN:GetVariable('MetricsMode', 'Self')):lower()
  if m == 'hwinfo' then return 'hwinfo' end
  return 'self'
end

local function sensorOk(sensorText)
  if #sensors == 0 then return true end
  local s = sensorText:lower()
  for _, pat in ipairs(sensors) do
    if s:find(pat, 1, true) then return true end
  end
  return false
end

local function disableMeasure(name)
  local m = SKIN:GetMeasure(name)
  if m then m:Disable() end
end

local function readNative()
  return measureValue(nameNative)
end

local function manageSources()
  local mm = getMetricsMode()
  if mm == 'hwinfo' then
    for item in nativeList:gmatch('[^,]+') do
      disableMeasure(trim(item))
    end
  else
    for i = 0, slots - 1 do
      disableMeasure('mHwLabel' .. i)
      disableMeasure('mHwSensor' .. i)
      disableMeasure('mHwValue' .. i)
    end
  end
end

local function readHwinfo()
  local rows = {}
  for i = 0, slots - 1 do
    local lm = SKIN:GetMeasure('mHwLabel' .. i)
    local vm = SKIN:GetMeasure('mHwValue' .. i)
    local sm = SKIN:GetMeasure('mHwSensor' .. i)
    if lm and vm then
      rows[#rows + 1] = {
        label  = trim(lm:GetStringValue() or ''):lower(),
        value  = vm:GetStringValue() or '',
        sensor = sm and (sm:GetStringValue() or '') or '',
      }
    end
  end
  for _, w in ipairs(wanted) do
    for _, r in ipairs(rows) do
      if r.label == w and sensorOk(r.sensor) then
        local v = firstNumber(r.value)
        if v then return v end
      end
    end
  end
  return nil
end

function Initialize()
  mode         = SELF:GetOption('Mode', 'Read'):lower()
  slots        = tonumber(SELF:GetOption('Slots', '10')) or 10
  clamp        = tonumber(SELF:GetOption('Clamp', '0')) or 0
  wanted       = splitList(SELF:GetOption('Labels', ''))
  sensors      = splitList(SELF:GetOption('Sensor', ''))
  fallback     = SELF:GetOption('Fallback', '')
  selectName   = SELF:GetOption('Select', '')
  nameA        = SELF:GetOption('A', '')
  nameB        = SELF:GetOption('B', '')
  tagA         = SELF:GetOption('TagA', 'iGPU')
  tagB         = SELF:GetOption('TagB', 'dGPU')
  nameNative   = SELF:GetOption('Native', '')
  nameILoad    = SELF:GetOption('ILoad', '')
  nameDLoad    = SELF:GetOption('DLoad', '')
  nameDTemp    = SELF:GetOption('DTemp', '')
  nameIExists  = SELF:GetOption('IExists', '')
  nameDExists  = SELF:GetOption('DExists', '')
  threshold    = tonumber(SELF:GetOption('Threshold', '5')) or 5
  nativeList   = SELF:GetOption('NativeMeasures', '')
  current      = -1
  usingB       = false

  if mode == 'manage' then
    manageSources()
  end
end

function Update()
  if mode == 'none' or mode == 'manage' then
    return 0
  end

  local mm = getMetricsMode()

  if mode == 'active' then
    local il = measureValue(nameILoad)
    local dl = measureValue(nameDLoad)
    local dt = measureValue(nameDTemp)
    if mm == 'hwinfo' then
      usingB = (il < 0) or (dt > 0 and dl >= threshold)
    else
      local ie = measureValue(nameIExists)
      local de = measureValue(nameDExists)
      if de >= 1 and ie < 1 then
        usingB = true
      elseif de >= 1 and dt > 0 and dl >= threshold then
        usingB = true
      else
        usingB = false
      end
    end
    current = usingB and 1 or 0
    return current
  end

  if mode == 'pick' then
    usingB = measureValue(selectName) >= 1
    current = measureValue(usingB and nameB or nameA)
    return current
  end

  local v
  if mm == 'hwinfo' then
    v = readHwinfo()
  else
    v = readNative()
  end

  if (v == nil or v <= 0) and fallback ~= '' then
    local fv = measureValue(fallback)
    if fv > 0 then v = fv end
  end
  if v == nil then
    current = -1
  else
    if clamp > 0 and v > clamp then v = clamp end
    current = v
  end
  return current
end

-- [&mGPU:Num()]
function Num()
  if current < 0 then return '--' end
  return string.format('%d', math.floor(current + 0.5))
end

-- [&mGPUTemp:Temp()]
-- A reading of 0 means the sensor is asleep (idle dGPU), not 0 degrees.
function Temp()
  if current <= 0 then return '--' end
  return string.format('%d C', math.floor(current + 0.5))
end

-- [&mGPU:Tag()]
function Tag()
  return usingB and tagB or tagA
end

-- ----- widget resizing -----
local function writeScale(v)
  v = math.max(0.6, math.min(2.5, v))
  v = math.floor(v * 100 + 0.5) / 100
  local s = (string.format('%.2f', v):gsub(',', '.'))
  SKIN:Bang('!WriteKeyValue', 'Variables', 'Scale', s, SKIN:ReplaceVariables('#@#Variables.inc'))
  SKIN:Bang('!Refresh')
end

function ScaleBy(step)
  writeScale((tonumber(SKIN:GetVariable('Scale')) or 1) + step)
end

function ScaleTo(v)
  writeScale(tonumber(v) or 1)
end
