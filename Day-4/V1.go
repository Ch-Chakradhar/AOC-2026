//go:build V1

package main

import (
	"fmt"
)

func comp(x string, y string) (bool, string) {
	s := x
	if x == y {
		return true, x
	}
	if len(x) < len(y) {
		println(x, y)
		panic("Error")
	}
	for i := 0; i < len(y); i++ {
		if x[i] == '?' && y[i] != '?' {
			b := []byte(s)
			b[i] = y[i]
			s = string(b)
			continue
		}
		if y[i] != '?' && x[i] != y[i] {
			return false, s
		}
	}
	return true, s
}

func main() {
	var line string
	ans := 0
	for {
		_, err := fmt.Scan(&line)
		if err != nil {
			break
		}
		l := len(line)
		for i := 1; i <= l; i++ {
			subst := line[:i]
			j := i
			flag := true
			for ; i+j <= l; j += i {
				var res bool
				res, subst = comp(subst, line[j:i+j])
				if !res {
					flag = false
					break
				}
			}
			if flag {
				x, _ := comp(subst, line[j:len(line)])
				if x {
					ans += i
					break
				}
			}
		}
	}
	println(ans)
}
