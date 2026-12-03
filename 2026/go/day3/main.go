package main

import (
	"fmt"
	"slices"

	"github.com/michaelgov-ctrl/aoc/2026/utils"
)

type Terrain = rune

const (
	Tree   Terrain = '#'
	Ground Terrain = '.'
)

func main() {
	// I'm just looking to extract the indices of a given tree in it's row
	var compressed [][]int
	utils.ForEachLineInFile("day3/input.txt", func(s string) {
		var temp []int
		for j, r := range s {
			if r == Tree {
				temp = append(temp, j)
			}
		}
		compressed = append(compressed, temp)
	})

	var ret int
	for top := 0; top < len(compressed)-1; top++ {
		for left := 0; left < len(compressed[top])-1; left++ {
			for right := left + 1; right < len(compressed[top]); right++ {
				topLeft, topRight := compressed[top][left], compressed[top][right]

				for bottom := top + 1; bottom < len(compressed); bottom++ {
					if slices.Contains(compressed[bottom], topLeft) &&
						slices.Contains(compressed[bottom], topRight) &&
						topRight-topLeft == bottom-top {
						ret++
					}
				}
			}
		}
	}

	fmt.Printf("problem 1: %d\n", ret)
}
