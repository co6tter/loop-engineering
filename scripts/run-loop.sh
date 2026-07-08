#!/usr/bin/env bash
# ループ実行ランナー
#   使い方: ./scripts/run-loop.sh <loop-dir>
#   例:     ./scripts/run-loop.sh examples/docs-lint-report
#
# loop.yaml の停止条件（予算キャップ・タイムアウト）を強制した上で
# Claude Code をヘッドレス実行し、実行ログとコストを logs/ に記録する。
set -euo pipefail

LOOP_DIR="${1:?使い方: run-loop.sh <loop-dir>}"
PROMPT_FILE="$LOOP_DIR/prompt.md"
CONFIG_FILE="$LOOP_DIR/loop.yaml"

[[ -f "$PROMPT_FILE" && -f "$CONFIG_FILE" ]] || {
  echo "エラー: $LOOP_DIR に prompt.md / loop.yaml が必要です" >&2
  exit 1
}

# loop.yaml の簡易パース（key: value 形式のみ対応）
yaml_get() {
  grep -E "^[[:space:]]*$1:" "$CONFIG_FILE" | head -1 \
    | sed -E 's/^[^:]+:[[:space:]]*//; s/[[:space:]]*#.*$//; s/"//g; s/[[:space:]]+$//'
}

name=$(yaml_get name)
budget=$(yaml_get max_budget_usd)
timeout_min=$(yaml_get timeout_minutes)
permission_mode=$(yaml_get permission_mode)

log_dir="logs/${name:-$(basename "$LOOP_DIR")}"
mkdir -p "$log_dir"
log_file="$log_dir/$(date +%Y%m%d-%H%M%S).json"

echo "ループ実行: $name (budget=\$$budget, timeout=${timeout_min}min, permission=$permission_mode)"

# timeout コマンド: macOS では coreutils の gtimeout を使う
timeout_cmd=""
if command -v timeout >/dev/null; then
  timeout_cmd="timeout $((timeout_min * 60))"
elif command -v gtimeout >/dev/null; then
  timeout_cmd="gtimeout $((timeout_min * 60))"
else
  echo "警告: timeout コマンドが無いため実行時間上限なしで実行します" >&2
fi

# shellcheck disable=SC2086
$timeout_cmd claude -p "$(cat "$PROMPT_FILE")" \
  --output-format json \
  --max-budget-usd "$budget" \
  --permission-mode "${permission_mode:-default}" \
  >"$log_file" || {
  echo "エラー: ループが異常終了しました。ログ: $log_file" >&2
  exit 1
}

# コスト計測（ループ税の監視。docs/05 参照）
if command -v jq >/dev/null; then
  jq -r '"結果: \(.subtype) / コスト: $\(.total_cost_usd) / ターン数: \(.num_turns)"' "$log_file"
  echo "--- エージェントの報告 ---"
  jq -r '.result' "$log_file"
else
  echo "ログ: $log_file (jq が無いため要約をスキップ)"
fi
