import Foundation

func findFinalDestination(_ paths: [(String, String)]) -> String {
    for (from, to) in paths {
        if from == to { return "ОШИБКА" }
    }
    if hasCycle(paths) { return "ОШИБКА" }

    let starts = Set(paths.map { $0.0 })
    for (_, to) in paths {
        if !starts.contains(to) { return to }
    }
    return "ОШИБКА"
}

func hasCycle(_ paths: [(String, String)]) -> Bool {
    var graph: [String: [String]] = [:]
    var allCities: Set<String> = []
    
    for (from, to) in paths {
        graph[from, default: []].append(to)
        allCities.insert(from)
        allCities.insert(to)
    }
    
    var visited: Set<String> = []
    var recStack: Set<String> = []
    
    func hasCycleFrom(_ city: String) -> Bool {
        visited.insert(city)
        recStack.insert(city)
        
        if let neighbors = graph[city] {
            for neighbor in neighbors {
                if recStack.contains(neighbor) {
                    return true
                }
                if !visited.contains(neighbor) && hasCycleFrom(neighbor) {
                    return true
                }
            }
        }
        
        recStack.remove(city)
        return false
    }
    
    for city in allCities {
        if !visited.contains(city) && hasCycleFrom(city) {
            return true
        }
    }
    return false
}
func main() {
    /*guard let content = try? String(contentsOfFile: "input.txt", encoding: .utf8) else {
        fputs("Ошибка: не удалось открыть input.txt\n", stderr)
        exit(1)
    }

    let tokens = content.split { $0.isWhitespace }.map(String.init)
    var paths: [(String, String)] = []
    for i in stride(from: 0, to: tokens.count - 1, by: 2) {
        paths.append((tokens[i], tokens[i+1]))
    }

    if !paths.isEmpty {
        let result = findFinalDestination(paths)
        try? result.write(toFile: "output.txt", atomically: true, encoding: .utf8)
    } else {
        fputs("Ошибка: пустой ввод\n", stderr)
    }
    */
    //Консольный ввод/вывод
    print("Введите пары маршрутов (Ctrl+D/Z для завершения):")
    var paths: [(String, String)] = []
    while let line = readLine() {
        let parts = line.split(separator: " ").map(String.init)
        if parts.count == 2 { paths.append((parts[0], parts[1])) }
    }
    if !paths.isEmpty {
        print(findFinalDestination(paths))
    }
    
}

main()