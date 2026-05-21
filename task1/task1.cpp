#include <iostream>
#include <string>
#include <fstream>

bool isCyclicShift(const std::string& S, const std::string& T) {
    if (S.length() != T.length()) return false;
    std::string SS = S + S;
    return SS.find(T) != std::string::npos;
}

int main() {
    //работа с файлами
    /*std::ifstream fin("input.txt");
    std::ofstream fout("output.txt");

    if (!fin.is_open() || !fout.is_open()) {
        std::cerr << "Ошибка: не удалось открыть файлы input.txt / output.txt\n";
        return 1;
    }

    std::string S, T;
    if (fin >> S >> T) {
        bool result = isCyclicShift(S, T);
    //    fout << (result ? "YES" : "NO") << std::endl;
        
        //формат вывода 2
        fout << "S = \"" << S << "\", T = \"" << T << "\" -> " 
            << (result ? "Является циклическим сдвигом" : "НЕ является") << std::endl;
    } else {
        std::cerr << "Ошибка чтения данных из input.txt\n";
    }

    fin.close();
    fout.close();
    */
    //Консольный ввод/вывод
    
    std::string S, T;
    std::cout << "S: "; std::cin >> S;
    std::cout << "T: "; std::cin >> T;
    std::cout << (isCyclicShift(S, T) ? "YES" : "NO") << std::endl;
    
    return 0;
}