//go:build V1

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
	var line []byte
	ans := 0
	for {
		_, err := fmt.Scan(&line)
		if err != nil {
			break
		}
		l := len(line)
		for i := 1; i <= l; i++ {
			subst := slices.Clone(line[:i])
			j := i
			flag := true
			for ; i+j <= l; j += i {
				if !comp(subst, line[j:i+j]) {
					flag = false
					break
				}
			}
			if flag {
				if comp(subst, line[j:len(line)]) {
					ans += i
					break
				}
			}
		}
	}
	println(ans)
}
