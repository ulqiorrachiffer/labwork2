const fs = require('fs');

function isCyclicShift(S, T) {
    if (S.length !== T.length) return false;
    return (S + S).includes(T);
}

function main() {
    //Работа с файлами
    /*try {
        if (!fs.existsSync('input.txt')) {
            process.stderr.write("Ошибка: не удалось открыть input.txt\n");
            process.exit(1);
        }

        const tokens = fs.readFileSync('input.txt', 'utf8').split(/\s+/).filter(Boolean);
        const S = tokens[0] || '';
        const T = tokens[1] || '';

        if (S && T) {
            const result = isCyclicShift(S, T);
            fs.writeFileSync('output.txt', (result ? "YES" : "NO") + '\n');
        } else {
            process.stderr.write("Ошибка чтения данных из input.txt\n");
        }
    } catch (err) {
        process.stderr.write("Ошибка работы с файлами: " + err.message + "\n");
        process.exit(1);
    }
    */
    //Консольный ввод/вывод
    
    const readline = require('readline');
    const rl = readline.createInterface({ input: process.stdin, output: process.stdout });
    const ask = (q) => new Promise(res => rl.question(q, res));

    (async () => {
        const S = (await ask("S: ")).trim();
        const T = (await ask("T: ")).trim();
        rl.close();
        console.log(isCyclicShift(S, T) ? "YES" : "NO");
    })();
}

main();