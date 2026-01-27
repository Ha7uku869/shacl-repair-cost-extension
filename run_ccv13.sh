#!/bin/bash

# --- 設定 ---
JAR="target/shacl-repairs-1.2.1-SNAPSHOT.jar"
BASE_DIR="experiment/tradeoff/test_CCV_13"
DATA="${BASE_DIR}/test_CCV_13_data.ttl"
SHAPES="${BASE_DIR}/test_CCV_13_shapes.ttl"
STRATEGY="${BASE_DIR}/strategy_business.ttl"
CONF_DEL="${BASE_DIR}/config_del_cheap.ttl"
CONF_ADD="${BASE_DIR}/config_add_cheap.ttl"
CONF_BASELINE="${BASE_DIR}/config_baseline.ttl"

# 整形用コマンド
# 今回は全てのAnswerを残したいので、add/delの改行整形のみ行います
FORMATTER="perl -pe 's/ (add|del|actualTarget)/\n  \$1/g'"

echo "=== CCV_13 実験を開始します（全Answerを出力） ==="

# --- パターン1: 戦略あり × 削除安い ---
echo "[1/6] Pattern 1 (Strategy + Del Cheap)..."
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$STRATEGY,$CONF_DEL" ${BASE_DIR}/result_p1.pl > /dev/null 2>&1
# --quiet オプションを削除しました
clingo ${BASE_DIR}/result_p1.pl | eval $FORMATTER > ${BASE_DIR}/result_p1.txt
echo " -> Saved to ${BASE_DIR}/result_p1.txt"

# --- パターン2: 戦略あり × 追加安い ---
echo "[2/6] Pattern 2 (Strategy + Add Cheap)..."
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$STRATEGY,$CONF_ADD" ${BASE_DIR}/result_p2.pl > /dev/null 2>&1
clingo ${BASE_DIR}/result_p2.pl | eval $FORMATTER > ${BASE_DIR}/result_p2.txt
echo " -> Saved to ${BASE_DIR}/result_p2.txt"

# --- パターン3: 戦略なし × 削除安い ---
echo "[3/6] Pattern 3 (No Strategy + Del Cheap)..."
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$CONF_DEL" ${BASE_DIR}/result_p3.pl > /dev/null 2>&1
clingo ${BASE_DIR}/result_p3.pl | eval $FORMATTER > ${BASE_DIR}/result_p3.txt
echo " -> Saved to ${BASE_DIR}/result_p3.txt"

# --- パターン4: 戦略なし × 追加安い ---
echo "[4/6] Pattern 4 (No Strategy + Add Cheap)..."
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$CONF_ADD" ${BASE_DIR}/result_p4.pl > /dev/null 2>&1
clingo ${BASE_DIR}/result_p4.pl | eval $FORMATTER > ${BASE_DIR}/result_p4.txt
echo " -> Saved to ${BASE_DIR}/result_p4.txt"

# --- ★追加: パターン5: 戦略あり × ベースライン(L2なし相当) ---
echo "[5/6] Pattern 5 (Baseline: Strategy + Add=1/Del=1)..."
# 戦略(L3)はあるが、コスト(L2)はフラット(1:1)な状態
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$STRATEGY,$CONF_BASELINE" ${BASE_DIR}/result_p5.pl > /dev/null 2>&1
clingo ${BASE_DIR}/result_p5.pl | eval $FORMATTER > ${BASE_DIR}/result_p5.txt
echo " -> Saved to ${BASE_DIR}/result_p5.txt"

# --- ★追加: パターン6: 完全ベースライン (戦略なし × L2なし) ---
echo "[6/6] Pattern 6 (Pure Baseline: No Strategy + Add=1/Del=1)..."
# 戦略もコスト調整もない、純粋な「手数最小化」
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$CONF_BASELINE" ${BASE_DIR}/result_p6.pl > /dev/null 2>&1
clingo ${BASE_DIR}/result_p6.pl | eval $FORMATTER > ${BASE_DIR}/result_p6.txt
echo " -> Saved to ${BASE_DIR}/result_p6.txt"

echo "=== 完了 ==="