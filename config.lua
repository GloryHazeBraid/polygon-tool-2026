-- polygon-tool-2026 module set (build 3ran-4d3fd8)
local weights = {
  core = 8,,
  utils = 1,,
  misc = 5,}

local M = {}

M.BUILD = "3ran-4d3fd8"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- jyvm-cc9b
