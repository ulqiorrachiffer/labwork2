package main

import (
	"bufio"
	"fmt"
	"os"
	"strings"
)

func findFinalDestination(paths [][2]string) string {
	for _, p := range paths {
		if p[0] == p[1] {
			return "ОШИБКА"
		}
	}
	visited := make(map[string]bool)
	recStack := make(map[string]bool)
	
	var hasCycle func(string) bool
	hasCycle = func(city string) bool {
		visited[city] = true
		recStack[city] = true
		
		for _, p := range paths {
			if p[0] == city {
				if !visited[p[1]] {
					if hasCycle(p[1]) {
						return true
					}
				} else if recStack[p[1]] {
					return true
				}
			}
		}
		
		delete(recStack, city)
		return false
	}
	for _, p := range paths {
		if !visited[p[0]] {
			if hasCycle(p[0]) {
				return "ОШИБКА"
			}
		}
	}
	starts := make(map[string]struct{})
	for _, p := range paths { starts[p[0]] = struct{}{} }
	for _, p := range paths {
		if _, ok := starts[p[1]]; !ok { return p[1] }
	}
	return "ОШИБКА"
}
func main() {
	/*fin, err := os.Open("input.txt")
	if err != nil { fmt.Fprintln(os.Stderr, "Ошибка открытия input.txt"); os.Exit(1) }
	defer fin.Close()

	fout, err := os.Create("output.txt")
	if err != nil { fmt.Fprintln(os.Stderr, "Ошибка создания output.txt"); os.Exit(1) }
	defer fout.Close()

	var paths [][2]string
	scanner := bufio.NewScanner(fin)
	for scanner.Scan() {
		fields := strings.Fields(scanner.Text())
		if len(fields) == 2 { paths = append(paths, [2]string{fields[0], fields[1]}) }
	}

	if len(paths) > 0 {
		fmt.Fprintln(fout, findFinalDestination(paths))
	} else {
		fmt.Fprintln(os.Stderr, "Ошибка: пустой ввод")
	}*/
	//Консольный ввод/вывод
	var paths [][2]string
	//var from, to string
	scanner := bufio.NewScanner(os.Stdin)
	for scanner.Scan() {
		fields := strings.Fields(scanner.Text())
		if len(fields) == 2 { paths = append(paths, [2]string{fields[0], fields[1]}) }
	}
	if len(paths) > 0 {
		fmt.Println(findFinalDestination(paths))
	}
}