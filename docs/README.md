# ドキュメント目次

ループエンジニアリングを体系的に理解するためのドキュメント群です。番号順に読むことを想定しています。

## 読む順番

1. **[ループエンジニアリングとは](01-what-is-loop-engineering.md)** — まずここから。定義と、プロンプト → コンテキスト → ハーネス → ループという 4 世代の進化を押さえる
2. **[ループの解剖学](02-loop-anatomy.md)** — ループを構成する基本サイクルと 6 つの構成要素、そして最重要の「停止条件」の設計
3. **[設計パターン](03-design-patterns.md)** — 実績のある 5 つのループ設計パターンと使い分け
4. **[導入ガイド](04-getting-started.md)** — 自分の業務のどこに適用すべきか、L1 → L3 の段階的導入手順
5. **[落とし穴とコスト](05-pitfalls-and-costs.md)** — ループ税（トークンコスト）、コンテキスト腐敗などの失敗モードと対策

## 3 行まとめ

- ループエンジニアリングとは、AI に**都度指示を打つのをやめ**、「計画 → 実行 → 観測 → 修正」を目標達成まで自律的に繰り返す**システム（ループ）を設計する**手法
- プロンプトエンジニアリングが「良い指示文を書く個人スキル」なのに対し、ループエンジニアリングは「AI が自律的に動き続ける仕組みを作る設計スキル」
- ボトルネックは「書くこと」から「回し方の設計（オーケストレーション）」へ移った — これが 2026 年にこの言葉が生まれた背景

## 参考リンク

- [Findy Team+ — ループエンジニアリングとは？](https://jp.findy-team.io/blogs/loop-engineering/)
- [AI総合研究所 — ループエンジニアリングとは？6つの構成要素](https://www.ai-souken.com/article/what-is-loop-engineering)
- [Tosea.ai — Loop Engineering: A Complete Guide (2026)](https://tosea.ai/blog/loop-engineering-ai-agents-complete-guide-2026)
- [ADTmag — Loop Engineering Emerges as Developers Put AI Coding Agents on Repeat](https://adtmag.com/articles/2026/07/01/loop-engineering-emerges-as-developers-put-ai-coding-agents-on-repeat.aspx)
- [Kilo — What Is Loop Engineering?](https://kilo.ai/articles/what-is-loop-engineering)
