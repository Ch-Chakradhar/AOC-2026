var grid: [[Bool]] = []

while let l = readLine() {
    var line: [Bool] = []
    for c in l {
        if c == "#"{
            line.append(true)
        }else{
            line.append(false)
        }
    }
    grid.append(line)
}
var ans = 0
for i in grid.indices {
    for j in grid.indices {
        for k in grid.indices {
            if (i + k + 1 < grid.count && j + k + 1 < grid[0].count){
                if (grid[i][j] && grid[i + k + 1][j] && grid[i][j + k + 1] && grid[i + k + 1][j + k + 1]) {
                    ans += 1
                }
            }
        }
    }
}
print(ans)