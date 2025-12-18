package org.shacl.repairs.processor;

import org.eclipse.rdf4j.model.Model;
import org.eclipse.rdf4j.model.Namespace;
import org.eclipse.rdf4j.model.impl.LinkedHashModel;
import org.eclipse.rdf4j.rio.RDFFormat;
import org.eclipse.rdf4j.rio.RDFParser;
import org.eclipse.rdf4j.rio.Rio;
import org.eclipse.rdf4j.rio.helpers.BasicParserSettings;
import org.eclipse.rdf4j.rio.helpers.StatementCollector;
import org.shacl.repairs.data.RepairData;
import org.shacl.repairs.data.SHACLData;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.HashSet;
import java.util.Set;

public class RepairProgram {

    public void createRepairProgram(String dataFile, String shapesFile, String rulesFile) throws IOException {
        createRepairProgram(dataFile, shapesFile, rulesFile, null, true);
    }

    public void createRepairProgram(String dataFile, String shapesFile, String rulesFile, boolean xsd) throws IOException {
        createRepairProgram(dataFile, shapesFile, rulesFile, null, xsd);
    }

    public void createRepairProgram(String dataFile, String shapesFile, String rulesFile, String repairStrategiesFile) throws IOException {
        createRepairProgram(dataFile, shapesFile, rulesFile, repairStrategiesFile, true);
    }

    public void createRepairProgram(String dataFile, String shapesFile, String rulesFile, String repairStrategiesFile, boolean xsd) throws IOException {

        SHACLData.init();
        RepairData.init();

        // 複数ファイル対応：カンマ区切りで配列にして渡す
        if (repairStrategiesFile != null) {
            String[] strategyFiles = repairStrategiesFile.split(",");
            createRepairStrategyRules(strategyFiles);
        }

        try(InputStream inputStream = new FileInputStream(shapesFile)) {
            // Utils.nss がまだ null の場合のガードを入れる（戦略ファイル読み込み時にもセットされるが念のため）
            Set<Namespace> namespaces = Rio.parse(inputStream, SHACLData.getBaseURI(), RDFFormat.TURTLE).getNamespaces();
            if (Utils.nss == null) {
                Utils.nss = namespaces;
            } else {
                Utils.nss.addAll(namespaces);
            }
        }

        RDFParser rdfParser = Rio.createParser(Rio.getParserFormatForFileName(dataFile).get());
        rdfParser.getParserConfig().set(BasicParserSettings.PRESERVE_BNODE_IDS, true);

        Model dataModel;
        try (InputStream inputStream = Files.newInputStream(Paths.get(dataFile))) {
            dataModel = new LinkedHashModel();
            rdfParser.setRDFHandler(new StatementCollector(dataModel));
            rdfParser.getParserConfig().set(BasicParserSettings.VERIFY_URI_SYNTAX, false);
            rdfParser.parse(inputStream, SHACLData.getBaseURI());
        }

        rdfParser = Rio.createParser(RDFFormat.TURTLE);
        rdfParser.getParserConfig().set(BasicParserSettings.PRESERVE_BNODE_IDS, true);

        if (xsd) {
            try (InputStream inputStream = RepairProgram.class.getResourceAsStream("xsd-datatypes.ttl")) {
                rdfParser.setRDFHandler(new StatementCollector(dataModel));
                rdfParser.parse(inputStream, SHACLData.getBaseURI());
            }
        }

        Model shapesModel;
        try (InputStream inputStream = Files.newInputStream(Paths.get(shapesFile))) {
            shapesModel = new LinkedHashModel();
            rdfParser.setRDFHandler(new StatementCollector(shapesModel));
            rdfParser.parse(inputStream, SHACLData.getBaseURI());
        }

        // ここでの戦略ファイル読み込みは重複するため削除しても良いが、念のため残すならパス分割が必要
        // 今回は createRepairStrategyRules で既に処理済みなので、Utils.nss の更新だけ行う
        if (repairStrategiesFile != null) {
            String[] strategyFiles = repairStrategiesFile.split(",");
            for (String path : strategyFiles) {
                String cleanPath = path.trim();
                 if (cleanPath.isEmpty()) continue;
                 try (InputStream inputStream = new FileInputStream(cleanPath)) {
                    Set<Namespace> namespaces = Rio.parse(inputStream, SHACLData.getBaseURI(), RDFFormat.TURTLE).getNamespaces();
                    if (Utils.nss != null) Utils.nss.addAll(namespaces);
                } catch (Exception e) {
                    // 無視または警告
                }
            }
        }

        try (InputStream inputStream = new FileInputStream(shapesFile)) {
             Set<Namespace> namespaces = Rio.parse(inputStream, SHACLData.getBaseURI(), RDFFormat.TURTLE).getNamespaces();
             if (Utils.nss != null) Utils.nss.addAll(namespaces);
        }

        ShapesParser.collectConstants(shapesModel, SHACLData.get());
        GraphParser.createGraphFacts(dataModel, SHACLData.get());

        RepairGenerator.processRepairs(dataModel, shapesModel, SHACLData.get(), RepairData.get());
        
        ShapesParser.createTargetRules(SHACLData.get(), RepairData.get());

        writeRules(rulesFile);
    }

    public void writeRules(String rules) throws IOException {
        Set<String> lines = new HashSet<>();
        File file = new File(rules);
        if (!file.exists()) {
            file.createNewFile();
        }

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file.getAbsolutePath()))) {
            writer.write("\n% Graph Data\n\n");
            for (String dataRule : SHACLData.get().getDataFacts()) { addLine(dataRule, lines, writer); }

            writer.write("\n% Shape Targets\n\n");
            for (String shapeTargetRule : RepairData.get().getShapeTargetRules()) { addLine(shapeTargetRule, lines, writer); }

            writer.write("\n% Constants\n\n");
            for (String constant : SHACLData.get().getConstantsFacts()) { addLine(constant, lines, writer); }

            writer.write("\n% Repair Targets\n\n");
            for (String repairTargetRule : RepairData.get().getRepairTargetRules()) { addLine(repairTargetRule, lines, writer); }

            writer.write("\n% Annotation Rules\n\n");
            for (String annotationRule : RepairData.get().getAnnotationRules()) { addLine(annotationRule, lines, writer); }

            writer.write("\n% Repair Rules\n\n");
            for (String repairRule : RepairData.get().getRepairRules()) { addLine(repairRule, lines, writer); }

            writer.write("\n% Interpretation Rules\n\n");
            for (String interpretationRule : RepairData.get().getInterpretationRules()) { addLine(interpretationRule, lines, writer); }

            writer.write("\n% Program Constraints\n\n");
            for (String programConstraint : RepairData.get().getProgramConstraints()) { addLine(programConstraint, lines, writer); }

            writer.write("\n% Change Set Rules\n\n");
            for (String changeSetRule : RepairData.get().getChangeSetRules()) { addLine(changeSetRule, lines, writer); }

            if (RepairData.get().getRepairStrategyRules().size() > 0) {
                writer.write("\n% Repair Strategy Rules\n\n");
                for (String changeSetRule : RepairData.get().getRepairStrategyRules()) { addLine(changeSetRule, lines, writer); }
            }

            writer.write("\n% Program Functions\n\n");
            writer.write("#show actualTarget/2 .\n");
            writer.write("#show skipTarget/2 .\n");
            writer.write("#show add/1 .\n");
            writer.write("#show del/1 .\n");

            writer.write("\n\n#script (lua)\n");
            writer.write("function new(S, X, E, C)\nlocal x = tostring(S) .. tostring(X) .. tostring(E) .. tostring(C)\nlocal result = 0\nfor i = 1, string.len(x) do\nresult = result + string.byte(x,i)\nend\nreturn tostring('new_' .. result)\nend\n#end .\n");
            
            writer.write("\n\n#script (lua)\n");
            writer.write("function gt(X,Y)\nif isNew(X) then return \"new\" end\nlocal x,y = getNumbers(X,Y)\nif x==nil or y==nil then return \"f\" end\nif x>y then return \"t\" else return \"f\" end\nend\n");
            writer.write("\nfunction lt(X,Y)\nif isNew(X) then return \"new\" end\nlocal x,y = getNumbers(X,Y)\nif x==nil or y==nil then return \"f\" end\nif x<y then return \"t\" else return \"f\" end\nend\n");
            writer.write("\nfunction geq(X,Y)\nif isNew(X) then return \"new\" end\nlocal x,y = getNumbers(X,Y)\nif x==nil or y==nil then return \"f\" end\nif x>=y then return \"t\" else return \"f\" end\nend\n");
            writer.write("\nfunction leq(X,Y)\nif isNew(X) then return \"new\" end\nlocal x,y = getNumbers(X,Y)\nif x==nil or y==nil then return \"f\" end\nif x<=y then return \"t\" else return \"f\" end\nend\n");
            writer.write("\nfunction getNumbers(X,Y)\nlocal x,_ = string.gsub(tostring(X),\"\\\"\",\"\")\nlocal y,_ = string.gsub(tostring(Y),\"\\\"\",\"\")\nlocal xn = tonumber(x)\nlocal yn = tonumber(y)\nreturn xn,yn\nend\n");
            writer.write("\nfunction isNew(X)\nreturn string.match(tostring(X), '^\"new')\nend\n#end .\n");
        }
    }

    private void addLine(String line, Set<String> lines, Writer writer) throws IOException {
        if ("\n".equals(line) || !lines.contains(line)) {
            lines.add(line);
            writer.write(line);
        }
    }

    // 【修正】配列を受け取るように変更
    private void createRepairStrategyRules(String[] paths) throws IOException {

        RDFParser rdfParser = Rio.createParser(RDFFormat.TURTLE);
        rdfParser.getParserConfig().set(BasicParserSettings.PRESERVE_BNODE_IDS, true);

        Model repairStrategiesModel = new LinkedHashModel();
        rdfParser.setRDFHandler(new StatementCollector(repairStrategiesModel));

        for (String path : paths) {
            String cleanPath = path.trim();
            if (cleanPath.isEmpty()) continue;
            
            File file = new File(cleanPath);
            if (!file.exists()) {
                System.out.println("Warning: Repair strategy file not found: " + cleanPath);
                continue;
            }

            try (InputStream inputStream = new FileInputStream(file)) {
                // 【重要】ここで NPE を防ぐ修正
                Set<Namespace> namespaces = Rio.parse(new FileInputStream(file), SHACLData.getBaseURI(), RDFFormat.TURTLE).getNamespaces();
                if (Utils.nss == null) {
                    Utils.nss = namespaces;
                } else {
                    Utils.nss.addAll(namespaces);
                }

                rdfParser.parse(inputStream, SHACLData.getBaseURI());
            }
        }

        RepairStrategyParser.createRepairStrategyRules(
                        repairStrategiesModel,
                        RepairData.get());
    }
}