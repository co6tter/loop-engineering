# loops/

ループ定義を置くディレクトリ。**1 ループ = 1 サブディレクトリ**。

## 構成

```text
loops/
├── _template/       # 新しいループを作るときにコピーする雛形
│   ├── loop.yaml    # メタデータ: レベル・トリガー・成功条件・停止条件
│   └── prompt.md    # エージェントへの指示
└── <loop-name>/     # 実運用するループ
```

## 新しいループの作り方

1. `_template/` をコピーしてループ名のディレクトリを作る
2. `loop.yaml` に成功条件（機械的に検証できるもの）と停止条件（予算・タイムアウト）を書く
3. `prompt.md` にゴール・手順・制約・停止条件を書く
4. まず L1（報告のみ）で回す: `./scripts/run-loop.sh loops/<loop-name>`
5. 実績を積んだら L2 → L3 に昇格させる（[docs/04](../docs/04-getting-started.md) 参照)

サンプルは [examples/docs-lint-report/](../examples/docs-lint-report/) にある。
