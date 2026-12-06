local cons = {}

for line in io.lines() do
    local i = 0
    local idx = nil
    for w in string.gmatch(line, "%d+") do
        local x = tonumber(w)
        if i == 0 then
            idx = x
            if not cons[x] then
                cons[idx] = {}
            end
        else
            table.insert(cons[idx], x)
            if not cons[x] then
                cons[x] = {}
            end
            table.insert(cons[x], idx)
        end
        i = i + 1
    end
end
local cons2 = {}
local cons2_eff = {}
while #cons2_eff ~= 1 do
    cons2 = {}
    cons2_eff = {}
    for i, adj in pairs(cons) do
        if #adj == 4 then
            cons2[i] = true
            table.insert(cons2_eff, i)
        end
    end
    local cons_cop = {}
    for i, adj in pairs(cons) do 
        if cons2[i] then
            for _, j in ipairs(adj) do
                if cons2[j] then
                    if not cons_cop[i] then
                        cons_cop[i] = {}
                    end
                    table.insert(cons_cop[i], j)
                end
            end
        end
    end
    cons = cons_cop
end
for i, _ in pairs(cons2) do
    print(i)
end