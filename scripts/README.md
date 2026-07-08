# scripts/

ループの運用を支えるスクリプトを置くディレクトリ。

## run-loop.sh

ループ実行ランナー。loop.yaml の停止条件（予算キャップ・タイムアウト）を強制した上で Claude Code をヘッドレス実行し、実行ログとコストを `logs/`（git 管理外）に記録する。

```bash
./scripts/run-loop.sh examples/docs-lint-report
```

やっていること:

- `--max-budget-usd` で予算キャップを強制（ループ税対策。[docs/05](../docs/05-pitfalls-and-costs.md) 参照）
- `timeout` / `gtimeout` で実行時間上限を強制（macOS では `brew install coreutils`）
- 実行結果 JSON を `logs/<loop-name>/` に保存し、コストとターン数を表示

## 今後追加するもの

- 計測の集計（ループごとの成功率・累計コストのレポート）
- GitHub Actions からの起動ラッパー
