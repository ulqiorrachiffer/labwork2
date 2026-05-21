import java.io.File
import java.io.PrintWriter
import java.util.Scanner

fun isCyclicShift(S: String, T: String): Boolean {
    if (S.length != T.length) return false
    return (S + S).contains(T)
}

fun main() {
    //работа с файлами
    /*val inputFile = File("input.txt")
    val outputFile = File("output.txt")

    if (!inputFile.canRead()) {
        System.err.println("Ошибка: не удалось открыть input.txt")
        return
    }

    val fileScanner = Scanner(inputFile)
    var S = ""
    var T = ""
    
    if (fileScanner.hasNext()) S = fileScanner.next()
    if (fileScanner.hasNext()) T = fileScanner.next()
    fileScanner.close()

    if (S.isNotEmpty() && T.isNotEmpty()) {
        val result = isCyclicShift(S, T)
        val writer = PrintWriter(outputFile)
        writer.println(if (result) "YES" else "NO")
        writer.close()
    } else {
        System.err.println("Ошибка чтения данных из input.txt")
    }
    */
    //Консольный ввод/вывод
    
    print("S: ")
    val S = readLine() ?: ""
    print("T: ")
    val T = readLine() ?: ""

    println(if (isCyclicShift(S, T)) "YES" else "NO")
    
}