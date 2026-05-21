#include <iostream>
#include <string>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <functional>

std::string findFinalDestination(const std::vector<std::pair<std::string, std::string>>& paths) {
    for (const auto& p : paths) {
        if (p.first == p.second) {
            return "ОШИБКА";
        }
    }
    
    std::unordered_set<std::string> visited;
    std::unordered_set<std::string> recStack;
    
    std::function<bool(const std::string&)> hasCycle = [&](const std::string& city) -> bool {
        visited.insert(city);
        recStack.insert(city);
        
        for (const auto& p : paths) {
            if (p.first == city) {
                if (visited.find(p.second) == visited.end()) {
                    if (hasCycle(p.second)) return true;
                } else if (recStack.find(p.second) != recStack.end()) {
                    return true;
                }
            }
        }
        
        recStack.erase(city);
        return false;
    };
    
    for (const auto& p : paths) {
        if (visited.find(p.first) == visited.end()) {
            if (hasCycle(p.first)) return "ОШИБКА";
        }
    }

    std::unordered_set<std::string> startCities;
    for (const auto& p : paths) startCities.insert(p.first);
    for (const auto& p : paths) {
        if (startCities.find(p.second) == startCities.end()) return p.second;
    }
    return "ОШИБКА";
}

int main() {
    /*
    std::ifstream fin("input.txt");
    std::ofstream fout("output.txt");

    if (!fin.is_open() || !fout.is_open()) {
        std::cerr << "Ошибка: не удалось открыть файлы\n";
        return 1;
    }

    std::vector<std::pair<std::string, std::string>> paths;
    std::string from, to;
    while (fin >> from >> to) paths.push_back({from, to});

    if (!paths.empty()) {
        std::string result = findFinalDestination(paths);
        //fout << result << "\n";
        //формат вывода 2
        fout << "Итоговый конечный пункт: " << result << "\n";
    } else {
        std::cerr << "Ошибка: пустой ввод\n";
    }
    fin.close(); fout.close();
    */
    //Консольный ввод/вывод
    std::vector<std::pair<std::string, std::string>> paths;
    std::string from, to;
    while (std::cin >> from >> to) paths.push_back({from, to});
    if (!paths.empty()) {
        std::string res = findFinalDestination(paths);
        std::cout << res << std::endl;
    }
    return 0;
}