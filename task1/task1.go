package main

import (
	//"bufio"
	"fmt"
	//"os"
	"strings"
)

func isCyclicShift(S, T string) bool {
	if len(S) != len(T) {
		return false
	}
	return strings.Contains(S+S, T)
}

func main() {
	//работа с файлами
	/*fin, err := os.Open("input.txt")
	if err != nil {
		fmt.Fprintln(os.Stderr, "Ошибка: не удалось открыть input.txt")
		os.Exit(1)
	}

	defer fin.Close()
	fout, err := os.Create("output.txt")
	if err != nil {
		fmt.Fprintln(os.Stderr, "Ошибка: не удалось создать output.txt")
		os.Exit(1)
	}
	defer fout.Close()

	scanner := bufio.NewScanner(fin)
	var S, T string
	
	if scanner.Scan() { S = strings.TrimSpace(scanner.Text()) }
	if scanner.Scan() { T = strings.TrimSpace(scanner.Text()) }

	if S != "" && T != "" {
		result := isCyclicShift(S, T)
		if result {
			fmt.Fprintln(fout, "YES")
		} else {
			fmt.Fprintln(fout, "NO")
		}
	} else {
		fmt.Fprintln(os.Stderr, "Ошибка чтения данных из input.txt")
	}
	*/
	//Консольный ввод/вывод
	
	var S, T string
	fmt.Print("S: ")
	fmt.Scan(&S)
	fmt.Print("T: ")
	fmt.Scan(&T)

	if isCyclicShift(S, T) {
		fmt.Println("YES")
	} else {
		fmt.Println("NO")
	}
	
}