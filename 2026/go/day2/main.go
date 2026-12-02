package main

import (
	"cmp"
	"fmt"
	"slices"
	"strings"

	"github.com/michaelgov-ctrl/aoc/2026/utils"
)

func main() {
	fmt.Printf("problem 1: %d\n", problem1("day2/input.txt"))
	fmt.Printf("problem 2: %d\n", problem2("day2/input.txt"))
}

var waypoints = map[rune]int{
	'r': 0,
	'o': 1,
	'y': 2,
	'g': 3,
	'b': 4,
	'v': 5,
}

var maxWaypointDistances = map[rune]int{
	'r': 0,
	'o': 5,
	'y': 4,
	'g': 3,
	'b': 2,
	'v': 1,
}

func problem1(path string) int {
	var instructionSets []string
	utils.ForEachLineInFile(path, func(s string) {
		instructionSets = append(instructionSets, s)
	})

	var ret int
	instructions, current := strings.Join(instructionSets, ""), 'r'
	for _, instruction := range instructions {
		ret += calculateDistance(current, instruction)
		current = instruction
	}

	return ret
}

func problem2(path string) int {
	var instructionSets []string
	utils.ForEachLineInFile(path, func(s string) {
		instructionSets = append(instructionSets, s)
	})

	instructions := []rune(strings.Join(instructionSets, ""))
	slices.SortFunc(instructions, func(a, b rune) int {
		return cmp.Compare(maxWaypointDistances[a], maxWaypointDistances[b])
	})

	var ret int
	current := 'r'
	for _, instruction := range instructions {
		ret += calculateDistance(current, instruction)
		current = instruction
	}

	return ret
}

func calculateDistance(a, b rune) int {
	ai, bi := waypoints[a], waypoints[b]
	ret := (bi + len(waypoints) - ai) % len(waypoints)
	if ret == 0 {
		return len(waypoints)
	}

	return ret
}
