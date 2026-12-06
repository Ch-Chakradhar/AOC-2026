-- ==, ~=

local x = {"sa", 23, true, false, nil}
local tab = {a = 1, health = 10 }

for line in io.lines() do
    for i = 1, #line do
        if i ~= 4 then
            print("Got char - " .. line:sub(i, i))
        else
            print("")
        end
    end
    for w in string.gmatch(line, "%d+") do
        local x = tonumber(w)
        print("Found number - ", x)
    end
end
