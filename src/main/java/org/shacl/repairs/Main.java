package org.shacl.repairs;

import org.shacl.repairs.processor.RepairProgram;
import org.shacl.repairs.program.RepairProgramRunnerGraphGenerator;

import java.io.File;
import java.io.IOException;

public class Main {

    public static void main(String[] args) throws IOException {

        // 【削除】コスト変数や引数解析ロジックは全て消去しました
        // cleanArgs も作らず、そのまま args を使います

        // 引数の数チェック (ダミー引数を含めて 4個 または 5個)
        if (args.length == 1) {
            System.out.println("Usage: java -jar ...jar org.shacl.repairs.Main <dataFile.ttl> <shapesFile.ttl> [repairStrategiesFile.ttl] <clingoFile.pl>");
            System.out.println("Options: Global costs (add/del) can now be defined inside the strategy file.");

        } else if (args.length != 4 && args.length != 5) {
            System.out.println("The number of provided files is " + (args.length - 1) + ", but should be 3 or 4.");

        } else {
            // args[0] はダミー(Mainクラス名など)として無視し、[1]から読み取る
            String dataFile = args[1];
            String shapesFile = args[2];

            if (!new File(dataFile).exists()) {
                System.out.println("Could not find data file " + dataFile);
            }
            if (!new File(shapesFile).exists()) {
                System.out.println("Could not find shapes file " + shapesFile);
            }

            // ケースA: 戦略ファイルなし (引数4つ)
            if (args.length == 4) {
                String clingoFile = args[3];

                // コスト引数なしで呼び出す
                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        null,   // repairStrategyなし
                        true    // xsdデフォルト
                );

                System.out.println("Clingo program created: " + clingoFile);

                RepairProgramRunnerGraphGenerator rrgg = new RepairProgramRunnerGraphGenerator();
                rrgg.runProgram(
                        clingoFile,
                        dataFile + ".additions.ttl",
                        dataFile + ".deletions.ttl",
                        dataFile);

                rrgg.repairDataGraph(dataFile,
                        dataFile + ".additions.ttl",
                        dataFile + ".deletions.ttl",
                        dataFile + ".repaired.ttl");

            // ケースB: 戦略ファイルあり (引数5つ)
            } else if (args.length == 5) {
                String repairStrategiesFile = args[3];
                String clingoFile = args[4];

                if (!new File(repairStrategiesFile).exists()) {
                    System.out.println("Could not find repair strategies file " + repairStrategiesFile);
                }

                // コスト引数なしで呼び出す
                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        repairStrategiesFile,
                        true
                );

                System.out.println("Clingo program with repair strategies created: " + clingoFile);

                RepairProgramRunnerGraphGenerator rrgg = new RepairProgramRunnerGraphGenerator();
                rrgg.runProgram(
                        clingoFile,
                        dataFile + ".additions.ttl",
                        dataFile + ".deletions.ttl",
                        dataFile);

                rrgg.repairDataGraph(dataFile,
                        dataFile + ".additions.ttl",
                        dataFile + ".deletions.ttl",
                        dataFile + ".repaired.ttl");
            }
        }
    }
}