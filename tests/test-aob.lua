local lunatest = require("tests.lunatest.lunatest")
local rps = require("RPS")

local test_aob = {}

function test_aob.test_scanForAOB_inclusive_max()
  local first = rps.scanForAOBsInMainModule("? ? ?")
  lunatest.assert_equal(first, rps.scanForAOB("? ? ?", first, first + 2))
  lunatest.assert_nil(rps.scanForAOB("? ? ?", first, first + 1))
end

function test_aob.test_scanForAOBsInMainModule_second_match()
  local first, second = rps.scanForAOBsInMainModule("? ? ?")
  lunatest.assert_equal(first + 1, second)
end

function test_aob.test_scanForAOBsInMainModule_not_found()
  local first, second = rps.scanForAOBsInMainModule(string.rep("37 9B E1 46 02 AF DC 85 ", 32))
  lunatest.assert_nil(first)
  lunatest.assert_nil(second)
end

return test_aob
