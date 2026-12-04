//go:build V2

package main

import (
	"fmt"
	"slices"
)

func comp(x []byte, y []byte) bool {
	if len(x) < len(y) {
		println(x, y)
		panic("Error")
	}
	for i := 0; i < len(y); i++ {
		if x[i] == '?' && y[i] != '?' {
			x[i] = y[i]
			continue
		}
		if y[i] != '?' && x[i] != y[i] {
			return false
		}
	}
	return true
}

func main() {
	res := []byte{}
	ans := 0
	for {
		var temp []byte
		_, err := fmt.Scan(&temp)
		if err != nil {
			break
		}
		res = append(res, temp...)
	}
	l := len(res)
	for i := 1; i <= l; i++ {
		subst := slices.Clone(res[:i])
		j := i
		flag := true
		for ; i+j <= l; j += i {
			if !comp(subst, res[j:i+j]) {
				flag = false
				break
			}
		}
		if flag {
			if comp(subst, res[j:len(res)]) {
				ans += i
				break
			}
		}
	}
	println(ans)
}
