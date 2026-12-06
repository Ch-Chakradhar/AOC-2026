local cons = {}
local coords_ac = {[1] = {47, 30}, [2] = {29, 59}, [3] = {56, 35}}
local coords_ex = {[1] = {11, 20}, [2] = {10, 22}, [3] = {12, 20}}

local function bfsDistances(start)
    local dist = {[start] = 0}
    local q = {start}
    local head = 1

    while head <= #q do
        local u = q[head]
        head = head + 1
        for _, v in ipairs(cons[u]) do
            if not dist[v] then
                dist[v] = dist[u] + 1
                table.insert(q, v)
            end
        end
    end

    return dist
end

-- {-18, 29} {27, 24} {-9, -5}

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

local cnt = 0
local cns = {}
for i, adj in pairs(cons) do
    if #adj == 2 then
        table.insert(cns, i)
    end
    cnt = cnt + 1
end

local p = {}

for i, a in ipairs(cns) do
    for j = i+1,#cns do
        table.insert(p, {a, cns[j]})
    end
end

local temp = {}

for _, k in ipairs(p) do
    local q = {}
    local vis = {}
    local head = 1
    table.insert(q, {k[1], 0, -1})
    while head <= #q do
        local x = q[head]
        if not vis[x[1]] then
            vis[x[1]] = true
            if x[1] == k[2] then
                if x[2] == 40 then
                    if not temp[k[1]] then
                        temp[k[1]] = {}
                    end
                    if not temp[k[2]] then
                        temp[k[2]] = {}
                    end
                    table.insert(temp[k[1]], k[2])
                    table.insert(temp[k[2]], k[1])
                end
                break
            end
            if x[2] < 41 then
                for _, v in ipairs(cons[x[1]]) do
                    if v ~= x[3] then
                        table.insert(q, {v, x[2]+1, x[1]})
                    end
                end
            end
        end
        head = head + 1
    end
end

local start = next(temp)
local order = {}
local curr = start
local prev = nil

repeat
    table.insert(order, curr)
    local nxt = nil
    for _, v in ipairs(temp[curr]) do
        if v ~= prev then
            nxt = v
            break
        end
    end
    prev, curr = curr, nxt
until not curr or curr == start

local variants = {}
local n = #order
for shift = 0, n - 1 do
    local rot = {}
    local rev = {}
    for i = 1, n do
        rot[i] = order[((i - 1 + shift) % n) + 1]
        rev[i] = order[((n - i - shift) % n) + 1]
    end
    table.insert(variants, rot)
    table.insert(variants, rev)
end

local cornerDist = {}
for _, c in ipairs(order) do
    cornerDist[c] = bfsDistances(c)
end

local targets = {1, 2, 3, 2026}

for _, variant in ipairs(variants) do
    local c1, c2 = variant[1], variant[2]
    local W = cornerDist[c1][c2]
    local coords = {}

    for _, t in ipairs(targets) do
        local d1 = cornerDist[c1][t]
        local d2 = cornerDist[c2][t]
        if d1 and d2 then
            local x = (d1 - d2 + W) / 2
            local y = (d1 + d2 - W) / 2
            coords[t] = {x, y}
        end
    end

    local diff_x = coords_ac[1][1] - coords[1][1]
    local diff_y = coords_ac[1][2] - coords[1][2]
    local ok = true
    for i = 2, 3 do
        if coords_ac[i][1] - coords[i][1] ~= diff_x or coords_ac[i][2] - coords[i][2] ~= diff_y then
            ok = false
            break
        end
    end

    if ok then
        print(coords[2026][1] + diff_x .. "," .. coords[2026][2] + diff_y)
    end
end