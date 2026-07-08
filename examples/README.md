# examples/

実験・サンプルループを置くディレクトリ。本運用前の L1（報告のみ）段階での試行や、設計パターンの検証はここで行う。

## docs-lint-report

最小の L1 ループ。リポジトリ内の Markdown を lint し、結果を**報告だけ**する（修正しない）。

```bash
./scripts/run-loop.sh examples/docs-lint-report
```

初めてのループ設計の参考として、[loop.yaml](docs-lint-report/loop.yaml)（成功条件・停止条件）と [prompt.md](docs-lint-report/prompt.md)（指示・制約）を見ること。

詳細は [docs/04-getting-started.md](../docs/04-getting-started.md) を参照。
