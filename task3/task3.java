import java.util.Scanner;
import java.io.*;

public class task3 {
    static int countEven(int n) {
        if (n < 10) return -1;
        int cnt = 0;
        while (n > 0) {
            if ((n % 10) % 2 == 0) cnt++;
            n /= 10;
        }
        return cnt;
    }

    public static void main(String[] args) throws IOException {
        //файловый ввод/вывод
        //Scanner sc = new Scanner(new File("input.txt"));
        //PrintWriter out = new PrintWriter("output.txt");

        //консольный ввод/вывод
        Scanner sc = new Scanner(System.in);
        PrintWriter out = new PrintWriter(System.out);
        

        if (sc.hasNextInt()) {
            int N = sc.nextInt();
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < N; i++) {
                if (sc.hasNextInt()) {
                    int val = sc.nextInt();
                    int r = countEven(val);
                    sb.append(r == -1 ? "-" : r).append(i == N - 1 ? "" : " ");
                }
            }
            out.println(sb);
        }
        out.flush(); out.close(); sc.close();
    }
}