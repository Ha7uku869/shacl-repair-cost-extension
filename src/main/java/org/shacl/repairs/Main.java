package org.shacl.repairs;

import org.shacl.repairs.processor.RepairProgram;
import org.shacl.repairs.program.RepairProgramRunnerGraphGenerator;

import java.io.File;
import java.io.IOException;

public class Main {

    public static void main(String[] args) throws IOException {

        int addCost = 1;
        int delCost = 1;

        java.util.List<String> argList = new java.util.ArrayList<>(java.util.Arrays.asList(args));
        
        // -addCost の解析と除去
        int addIndex = argList.indexOf("-addCost");
        if (addIndex != -1 && addIndex + 1 < argList.size()) {
            addCost = Integer.parseInt(argList.get(addIndex + 1));
            argList.remove(addIndex + 1);
            argList.remove(addIndex);
        }

        // -delCost の解析と除去
        int delIndex = argList.indexOf("-delCost");
        if (delIndex != -1 && delIndex + 1 < argList.size()) {
            delCost = Integer.parseInt(argList.get(delIndex + 1));
            argList.remove(delIndex + 1);
            argList.remove(delIndex);
        }

        // リストを配列に戻す（これで args[1] などが元のロジック通り使える）
        String[] cleanArgs = argList.toArray(new String[0]);

        if (cleanArgs.length == 1) {
            System.out.println("Usage: java -jar ./shacl-repairs-1.2.0-SNAPSHOT.jar org.shacl.repairs.Main <dataFile.ttl> <shapesFile.ttl> [repairStrategiesFile.ttl] <clingoFile.pl>");
            System.out.println("The program will read <dataFile.ttl> and <shapesFile.ttl>, create the Clingo repair program from the RDF and write it to <clingoFile.pl>. Optionally, a [repairStrategiesFile.ttl] can be provided.");
            System.out.println("Options: -addCost <int> -delCost <int>");

        } else if (cleanArgs.length != 4 && cleanArgs.length != 5) {
                System.out.println("The number of provided files is " + (cleanArgs.length-1) + ", but should be 3 or 4 (repair strategies).");

        } else {
            String dataFile = cleanArgs[1];
            String shapesFile = cleanArgs[2];

            if (!new File(dataFile).exists()) {
                System.out.println("Could not find data file " + dataFile);
            }
            if (!new File(shapesFile).exists()) {
                System.out.println("Could not find shapes file " + dataFile);
            }

            if (cleanArgs.length == 4) {
                String clingoFile = cleanArgs[3];

                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        null,   //repairStrategyなし
                        true,   //xsdデフォルト
                        addCost,
                        delCost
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

            } else if (cleanArgs.length == 5) {
                String repairStrategiesFile = cleanArgs[3];
                String clingoFile = cleanArgs[4];

                new RepairProgram().createRepairProgram(
                        dataFile,
                        shapesFile,
                        clingoFile,
                        repairStrategiesFile,
                        true,   //xsdデフォルト
                        addCost,
                        delCost
                );  

                if (!new File(repairStrategiesFile).exists()) {
                    System.out.println("Could not find repair strategies file " + dataFile);
                }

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
