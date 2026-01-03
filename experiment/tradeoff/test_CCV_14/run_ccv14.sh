#!/bin/bash

# --- 設定 ---
JAR="target/shacl-repairs-1.2.1-SNAPSHOT.jar"
BASE_DIR="experiment/tradeoff/test_CCV_14"

# 各種ファイルパス
DATA="${BASE_DIR}/test_CCV_14_data.ttl"
SHAPES="${BASE_DIR}/test_CCV_14_shapes.ttl"
STRATEGY="${BASE_DIR}/test_CCV_14_strategy.ttl"
CONF_ADD="${BASE_DIR}/config_add_cheap.ttl"
CONF_DEL="${BASE_DIR}/config_del_cheap.ttl"

# 【重要】Javaに確実に読み込ませるため、一時的にファイルを結合します
# これにより、Java側は「1つの完璧な設定ファイル」として処理できます
MERGED_ADD="${BASE_DIR}/merged_add_strategy.ttl"
MERGED_DEL="${BASE_DIR}/merged_del_strategy.ttl"

# 戦略(Strategy) + 設定(Config) を結合
cat $STRATEGY $CONF_ADD > $MERGED_ADD
cat $STRATEGY $CONF_DEL > $MERGED_DEL

# 出力整形用コマンド
FORMATTER="perl -pe 's/ (add|del|actualTarget)/\n  \$1/g'"

echo "=== CCV_14 実験開始（設定ファイル結合版） ==="

# ---------------------------------------------------------
# パターン1: 追加重視 (Strategy + Add Cheap)
# 期待値: Addコスト=1, Delコスト=100 -> add(hasParty) が選ばれる
# ---------------------------------------------------------
echo "[1/2] Pattern 1 (Strategy + Add Cheap)..."

# 1. Javaでビルド (結合したファイルを渡す)
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$MERGED_ADD" ${BASE_DIR}/result_14_add.pl > /dev/null 2>&1

# 2. Clingoで実行
clingo ${BASE_DIR}/result_14_add.pl 0 | eval $FORMATTER > ${BASE_DIR}/result_14_add.txt
echo " -> Saved to ${BASE_DIR}/result_14_add.txt"


# ---------------------------------------------------------
# パターン2: 削除重視 (Strategy + Del Cheap)
# 期待値: Addコスト=100, Delコスト=1 -> del(hasStatus) が選ばれる
# ---------------------------------------------------------
echo "[2/2] Pattern 2 (Strategy + Del Cheap)..."

# 1. Javaでビルド (結合したファイルを渡す)
java -jar $JAR org.shacl.repairs.Main $DATA $SHAPES "$MERGED_DEL" ${BASE_DIR}/result_14_del.pl > /dev/null 2>&1

# 2. Clingoで実行
clingo ${BASE_DIR}/result_14_del.pl 0 | eval $FORMATTER > ${BASE_DIR}/result_14_del.txt
echo " -> Saved to ${BASE_DIR}/result_14_del.txt"

# 一時ファイルの削除（必要なければコメントアウト）
rm $MERGED_ADD $MERGED_DEL

echo "=== 完了 ==="