# Loop Engineering

AI エージェントに人間が都度プロンプトを打つのではなく、**目標達成まで自律的に回り続ける「ループ」そのものを設計する**手法 — ループエンジニアリングの学習・実践リポジトリ。

## ドキュメント

[docs/](docs/) に体系的にまとめています。[docs/README.md](docs/README.md) から読み始めてください。

| ドキュメント | 内容 |
| --- | --- |
| [01 ループエンジニアリングとは](docs/01-what-is-loop-engineering.md) | 定義・背景・4 世代の進化 |
| [02 ループの解剖学](docs/02-loop-anatomy.md) | 基本サイクル・6 つの構成要素・停止条件 |
| [03 設計パターン](docs/03-design-patterns.md) | ReAct / Reflexion / Plan-and-Execute ほか |
| [04 導入ガイド](docs/04-getting-started.md) | 向くタスクの見極めと段階的導入（L1→L3） |
| [05 落とし穴とコスト](docs/05-pitfalls-and-costs.md) | ループ税・コンテキスト腐敗・失敗モードと対策 |

## ディレクトリ構成

```text
loop-engineering/
├── README.md          # このファイル
├── docs/              # ループエンジニアリングの解説ドキュメント
├── loops/             # ループ定義（トリガー・プロンプト・停止条件のセット）
├── skills/            # 知識バンドル（プロジェクト固有ルール・手順書）
├── scripts/           # ループの起動・検証・計測用スクリプト
└── examples/          # 実験・サンプルループ
```
