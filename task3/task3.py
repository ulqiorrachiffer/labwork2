import sys

def count_even(n):
    if n < 10:
        return "-"
    return str(sum(1 for d in str(n) if int(d) % 2 == 0))

def main():
    #Ввод из файла
    #with open("input.txt", "r") as f:
    #    data = f.read().split()
    #Ввод с консоли    
    data = sys.stdin.read().split()

    if not data:
        return

    N = int(data[0])
    nums = [int(x) for x in data[1:N+1]]
    res = [count_even(n) for n in nums]

    #Вывод в файл 
    #with open("output.txt", "w") as f:
    #   f.write(" ".join(res) + "\n")
        
    #Вывод в консоль 
    print(" ".join(res))

if __name__ == "__main__":
    main()