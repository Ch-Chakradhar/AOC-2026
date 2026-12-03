var grid: [[Bool]] = []

func sqrt(_ x: Int) -> Int {
    return Int(Double(x).squareRoot())
}

typealias Point2D = (x: Int, y: Int)

func sq_distance(_ p1: Point2D, _ p2: Point2D) -> Double {
    return Double(p2.x - p1.x) * Double(p2.x - p1.x) + Double(p2.y - p1.y) * Double(p2.y - p1.y)
}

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
for i1 in grid.indices {
    for j1 in grid.indices {
        if !grid[i1][j1] { continue }
        for i2 in i1..<(grid.count) {
            let s = (i1 == i2) ? (j1 + 1) : 0
            for j2 in s..<(grid[0].count) {
                if !grid[i2][j2] { continue }
                let cx = i1 + i2
                let cy = j1 + j2
                let dx = i1 - i2
                let dy = j1 - j2
                if (cx - dy) % 2 != 0 || (cy + dx) % 2 != 0 { continue }
                let p1 = ((cx - dy) / 2, (cy + dx) / 2)
                let p2 = ((cx + dy) / 2, (cy - dx) / 2)
                if p1.0 >= 0 && p1.0 < grid.count && p1.1 >= 0 && p1.1 < grid[0].count &&
                   p2.0 >= 0 && p2.0 < grid.count && p2.1 >= 0 && p2.1 < grid[0].count {
                    if grid[p1.0][p1.1] && grid[p2.0][p2.1] {
                        ans += 1
                    }
                }
            }
        }
    }
}
print(ans / 2)