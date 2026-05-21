#include <iostream>
#include <vector>
#include <fstream>
#include <string>

int countEvenDigits(int n) {
    if (n < 10) return -1; 
    int cnt = 0;
    while (n > 0) {
        if ((n % 10) % 2 == 0) cnt++;
        n /= 10;
    }
    return cnt;
}

int main() {
    //работа с файлом
    /*std::ifstream fin("input.txt");
    std::ofstream fout("output.txt");
    if (!fin.is_open() || !fout.is_open()) { std::cerr << "Ошибка файлов\n"; return 1; }

    int N; fin >> N;
    std::vector<int> a(N);
    for (int i = 0; i < N; ++i) fin >> a[i];

    for (int i = 0; i < N; ++i) {
        int res = countEvenDigits(a[i]);
        fout << (res == -1 ? "-" : std::to_string(res)) << (i == N - 1 ? "" : " ");
    }
    fout << "\n";
    fin.close(); fout.close();*/

    //Консольный ввод/вывод
    int N; std::cin >> N;
    std::vector<int> a(N);
    for (int i = 0; i < N; ++i) std::cin >> a[i];
    for (int i = 0; i < N; ++i) {
        int res = countEvenDigits(a[i]);
        std::cout << (res == -1 ? "-" : std::to_string(res)) << (i == N - 1 ? "" : " ");
    }
    std::cout << "\n";
    return 0;
}