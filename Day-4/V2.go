//go:build V2

package main

import (
	"fmt"
	"strings"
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
	var sb strings.Builder
	ans := 0
	for {
		var temp string
		_, err := fmt.Scan(&temp)
		if err != nil {
			break
		}
		sb.WriteString(temp)
	}
	res := sb.String()
	l := len(res)
	for i := 1; i <= l; i++ {
		subst := res[:i]
		j := i
		flag := true
		for ; i+j <= l; j += i {
			var r bool
			r, subst = comp(subst, res[j:i+j])
			if !r {
				flag = false
				break
			}
		}
		if flag {
			x, _ := comp(subst, res[j:len(res)])
			if x {
				ans += i
				break
			}
		}
	}
	println(ans)
}
