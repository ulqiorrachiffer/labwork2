package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
	"strings"
)

func countEven(n int) int {
	if n < 10 { return -1 } // цифра → маркер
	cnt := 0
	for n > 0 {
		if (n%10)%2 == 0 { cnt++ }
		n /= 10
	}
	return cnt
}

func main() {
	//работа с файлами
	/*fin, err := os.Open("input.txt")
	if err != nil { fmt.Fprintln(os.Stderr, "Ошибка открытия input.txt"); return }
	defer fin.Close()
	
	fout, err := os.Create("output.txt")
	if err != nil { fmt.Fprintln(os.Stderr, "Ошибка создания output.txt"); return }
	defer fout.Close()*/

	//Консольный ввод/вывод
	fin := os.Stdin
	fout := os.Stdout

	scanner := bufio.NewScanner(fin)
	if !scanner.Scan() {
		fmt.Fprintln(os.Stderr, "Ошибка: пустой ввод")
		return
	}
	tokens := strings.Fields(scanner.Text())
	if len(tokens) < 2 {
		fmt.Fprintln(os.Stderr, "Ошибка: ожидается формат 'N число1 число2 ...'")
		return
	}
	N, err := strconv.Atoi(tokens[0])
	if err != nil || N <= 0 {
		fmt.Fprintln(os.Stderr, "Ошибка: N должно быть натуральным числом")
		return
	}

	var res []string
	for i := 1; i <= N && i < len(tokens); i++ {
		val, err := strconv.Atoi(tokens[i])
		if err != nil {
			res = append(res, "?")
			continue
		}
		r := countEven(val)
		if r == -1 { res = append(res, "-") } else { res = append(res, strconv.Itoa(r)) }
	}
	fmt.Fprintln(fout, strings.Join(res, " "))
}