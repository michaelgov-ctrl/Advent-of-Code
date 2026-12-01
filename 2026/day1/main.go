package main

import (
	"cmp"
	"fmt"
	"slices"
	"strconv"

	"github.com/michaelgov-ctrl/aoc/2026/utils"
)

func main() {
	fmt.Printf("problem 1: %d\n", problem1("day1/input.txt"))
	fmt.Printf("problem 2: %d\n", problem2("day1/input.txt"))
}

type NumOccurence struct {
	num       string
	occurence int
}

func NewNumOccurence(num string, occurence int) NumOccurence {
	return NumOccurence{
		num:       num,
		occurence: occurence,
	}
}

func problem1(path string) int {
	return commonLogic(path, Descending)
}

func problem2(path string) int {
	return commonLogic(path, Ascending)
}

type SortType int

const (
	Ascending = iota
	Descending
)

func commonLogic(path string, sortType SortType) int {
	numCount := make(map[string]int)
	utils.ForEachLineInFile(path, func(s string) {
		numCount[s]++
	})

	candidates, i := make([]NumOccurence, len(numCount)), 0
	for k, v := range numCount {
		candidates[i] = NewNumOccurence(k, v)
		i++
	}

	if sortType == Ascending {
		slices.SortFunc(candidates, func(a, b NumOccurence) int {
			return cmp.Compare(a.occurence, b.occurence)
		})
	} else {
		slices.SortFunc(candidates, func(a, b NumOccurence) int {
			return cmp.Compare(b.occurence, a.occurence)
		})
	}

	ret := 1
	for i := 0; i < 3 && i < len(candidates); i++ {
		n, err := strconv.Atoi(candidates[i].num)
		if err != nil {
			panic(err)
		}

		ret *= n
	}

	return ret
}
