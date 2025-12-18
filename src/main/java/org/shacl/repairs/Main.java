package org.shacl.repairs;

import org.shacl.repairs.processor.RepairProgram;
import org.shacl.repairs.program.RepairProgramRunnerGraphGenerator;

import java.io.File;
import java.io.IOException;

public class Main {

    public static void main(String[] args) throws IOException {

        if (args.length == 1) {
            System.out.println("Usage: java -jar ...jar org.shacl.repairs.Main <dataFile.ttl> <shapesFile.ttl> [repairStrategiesFile.ttl] <clingoFile.pl>");
            System.out.println("Options: Global costs (add/del) can now be defined inside the strategy file. Separate multiple strategy files with a comma.");

        } else if (args.length != 4 && args.length != 5) {
            System.out.println("The number of provided files is " + (args.length - 1) + ", but should be 3 or 4.");

        } else {
            String dataFile = args[1];
            String shapesFile = args[2];

            if (!new File(dataFile).exists()) {
                System.out.println("Could not find data file " + dataFile);
            }
            if (!new File(shapesFile).exists()) {
                System.out.println("Could not find shapes file " + shapesFile);
            }

            if (args.length == 4) {
                String clingoFile = args[3];

                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        null,
                        true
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

            } else if (args.length == 5) {
                String repairStrategiesFile = args[3];
                String clingoFile = args[4];

                // 【修正】カンマで区切って個別にチェック
                String[] strategyFiles = repairStrategiesFile.split(",");
                for (String path : strategyFiles) {
                    if (!new File(path.trim()).exists()) {
                         System.out.println("Could not find repair strategies file " + path.trim());
                    }
                }

                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        repairStrategiesFile, // 内部でカンマ区切りを処理します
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