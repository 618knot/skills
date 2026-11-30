---
name: tech-slides
description: >-
  Design, generate, optimize, and self-review technical presentation decks in Markdown (Marp, Slidev, or generic Markdown) for software engineers.
  Use whenever the user asks to create or outline conference talks, lightning talks (LT), internal design/RFC reviews, or architecture sharing slides, optimize code/diagrams for slides, or audit/fix existing slide Markdown (e.g., "LTスライドを作って", "技術登壇の構成案を作って", "設計レビュー用スライドを作成して", "Marp/Slidevのスライドをレビュー・改善して").
  Do not use for standalone interactive HTML simulators (use interactive-explanation) or choreographed conceptual/PR playback animations (use explanatory-animation, animated-diagram, or pr-walkthrough-animation).
---

# Tech Slides

エンジニア向け技術プレゼンテーション・社内設計レビュー資料（Marp / Slidev / 汎用 Markdown）を、定量的 Lint 制約・認知負荷ガードレール・段階的視覚化ルールに基づいて構成設計・生成・セルフレビューするスキル。

> 配布前提：本スキルは特定エージェント専用コマンドや外部 CDN に依存しない。出力は標準 Markdown（Marp / Slidev 構文および自己完結型インライン CSS）で完結させること。

---

## モード定義（排他選択・混在禁止）

開始時に以下の 2 モードから **1 つだけを排他選択** し、1 つのデッキ内で混在（Slideument 化）させない（出典: Martin Fowler /『Presentation Patterns』）。

| 設計項目 | モードA：登壇・LT用（`mode: stage`） | モードB：社内共有・設計レビュー用（`mode: review` / Infodeck） |
| :--- | :--- | :--- |
| **想定用途・主役** | 物理会場投影・ウェビナー。**話し手のトークが主役** | 画面共有での議論・非同期 PDF/URL 配布。**スライド単体で読解完結** |
| **タイトル・見出し** | 13文字以内推奨（上限30字）のキーワード／結論宣言 | **Lede（リード文）方式**：主張を1文30字程度で完結記述 |
| **1スライド文字数** | 日本語 13〜105字以内（理想は図＋キーワード） / 英語 15語以内 | 日本語 105〜400字（詳細補足でも推奨500・上限750字） |
| **本文サイズ・余白** | 本文 28pt 以上推奨（最低 20〜24pt）、余白 40%以上・**下部10%空白** | 本文 18〜24px（注釈最小 14pt）、余白 30〜40% |
| **箇条書き・文章** | 最大3項目・体言止め（完全な文章を書かない） | Lede＋短段落／2カラム・比較表（ネスト最大3階層） |
| **コード提示** | 10〜15行以内（最大20行）、ハイライト／Magic Move で逐次解説 | 最大20行以内、ファイルパス・文脈・Before/After 並列明記 |
| **Mermaid ノード** | 5〜7ノード（上限9ノード）、Emergence で段階分割 | 9〜15ノード（上限20ノード）、subgraph で責務境界を明示 |
| **配色・時間軸** | 投影 AAA 7:1 目標、ステップ表示・枚数分割（上限なし）を積極活用 | AA 4.5:1 以上（白背景基本）、**静的 PDF 完結**（重なり配置禁止） |

- **スライド不要ゲート**：議事録・仕様詳細・長文解説のみで完結し同期説得が不要な場合は、無理にスライド化せず通常の Markdown ドキュメント共有を提案する（出典: Martin Fowler）。
- **Coda（末尾付録）分離**：モードA で配布補足・厳密ベンチマーク数値・代替案比較を残す場合は、本編へ詰め込まず末尾の Coda（付録）または別ドキュメントへ分離する。

---

## 必須のコア制約（常時適用ルール）

1. **1スライド1メッセージ・3秒ルール**：1スライド内の視覚チャンクは **3〜5個（上限7個）** に抑え、3秒以内で要旨を抽出できる粒度へ分割する（枚数コストはゼロ。出典:『Presentation Patterns』/ designwithjack.dev）。
2. **テキストと構造の厳格上限**：1行 **全角40文字（英語60文字）以内**・1スライド **最大12行**、見出しは **`h1`〜`h3` のみ**（`h4` 以降禁止）、最終行は **3文字以上** とし助詞・強調語句を分断しない（出典:『伝わるデザインの基本』/ Loglass 社 Marp 規約）。
3. **コードブロックの整形**：必ず言語識別子と等幅フォント（JetBrains Mono / Consolas / Monaco 等）を適用し、無関係なボイラープレートは `// ...` で省略する。1行は **半角50〜60文字以内**・最大 **20行以内**（モードAは **10〜15行以内**）に収める（出典: Loglass 社 Marp 規約 /『Presentation Patterns』）。
4. **空間設計とセーフエリア**：画面比率 **16:9（1920×1080px）**、全余白は **8px 倍数グリッド** を用い、四辺 **5%（96px）** のセーフエリアを確保する。モードAでは **下部10%を強制空白帯** とし、ロゴ等の反復装飾（Floodmarks）は表紙・最終スライドのみに限定する（出典: designwithjack.dev / Yaoyoroztech /『Presentation Patterns』）。
5. **配色とアクセシビリティ**：1デッキ **3〜4色以内**（無彩色グレー除く）・1スライドのアクセントカラーは **1色のみ**。色単独での意味伝達（赤緑のみ等）を禁止し、必ず形状・線種・太さ・ラベルを併用する（出典:『伝わるデザインの基本』/ WCAG 2.2）。
6. **禁止表現の排除**：**3Dグラフ・円グラフ・ドーナツグラフ・二重Y軸グラフ** の使用、およびツール側の **フォント自動縮小** による詰め込みを禁止する（出典:『Storytelling with Data』/『Presentation Patterns』）。
7. **Markdown レンダリング崩れ防止**：スライド区切り `---` 前後の空行確保、テーブルは **最大4〜5列・セル内全角15〜20文字以内**（超過時は `<br>` 改行または分割）、画像には `contain` / `width` 指定を必須とする（詳細は [references/constraints.md](./references/constraints.md)）。

---

## 実行ワークフローと Reference 読み込み指示

### Step 1: ヒアリング & モード選択
1. ユーザーから以下を確認する（未指定項目は端的に質問し確定させる）：
   - **目的と出力形式**：新規作成か既存レビューか / Marp・Slidev・汎用 Markdown のどれか
   - **モード判定**：`mode: stage`（モードA：登壇・LT）または `mode: review`（モードB：社内共有・設計レビュー）
   - **対象聴衆と前提知識**：ロール、期待する意思決定や持ち帰り（Takeaway）、定義が必要な専門用語
   - **持ち時間**：発表時間と質疑応答時間を分離して確認（例：5分枠なら発表4分＋質疑1分）
2. 既存スライドのレビュー・改修依頼の場合は、モードを確認したうえで **Step 4** へ進む（P0〜P2 の具体的な書き換えおよび数値ルール確認のため、[references/constraints.md](./references/constraints.md) と [references/anti-patterns.md](./references/anti-patterns.md) も併せて読み込む）。

### Step 2: 構成案作成
1. **[references/story-and-visuals.md](./references/story-and-visuals.md)** を読み込む。
2. `Fourthought` 4工程（①発想 → ②要素抽出 → ③ストーリー構成 → ④スライド設計）に従い、5種のテンプレートから最適な骨格を選定する。
3. 日本語発話速度 **300字/分**（専門用語多め **240字/分**）と **スライド枚数 ≒ 発表時間（分）** で枚数・時間配分を計算する。
4. 全スライドの **見出し（タイトル/Lede）だけを通読してストーリーが成立するか（水平論理）** と、各スライド要素が見出しを証明しているか（垂直論理）を検証し、必要なら箇条書きを図解・表・コード変換マトリクスで置き換えてから構成案を提示する。

### Step 3: スライド生成
1. **[references/constraints.md](./references/constraints.md)** と **[references/anti-patterns.md](./references/anti-patterns.md)** を読み込む。
2. 選択モードの定量 Lint 閾値と Marp / Slidev レンダリングガードレールを適用し、アンチパターン（`AP-01`〜`AP-14`）を回避しながら Markdown スライドを生成する。
3. 必要に応じてスピーカーノート（モードA：1スライド最大3箇条書き、発話文字数目安に整合）を付記する。

### Step 4: セルフレビュー & 自律修正
1. **[references/review-rubric.md](./references/review-rubric.md)** を読み込む。
2. **Phase 1（機械的 Lint ゲート `GATE-01`〜`GATE-09`）** を全スライドに実行し、違反があれば自動修正して **適合率 100%** にする。
3. **Phase 2（定性・構造評価ルーブリック：6軸×4点＝24点満点）** で採点し、**総合 20点以上 かつ 全軸 3点以上** に達するまで P0 → P1 → P2 の優先順位で自動リファクタリングする（最大3ループ。物理的情報過多等で解消不能な場合は分割・付録退避案をユーザーへ提示）。

### Step 5: 最終出力 & 確認事項の提示
1. 最終診断レポートサマリー（Phase 1 適合率、Phase 2 スコア、時間見積もり）と完成版スライド Markdown（または修正差分）を出力する。
2. Marp / Slidev 使用時は、PDF 書き出しやプレビューで **下部10%見切れ・Mermaid 折り返し・表幅・等幅フォント適用** を最終確認するよう案内する。

---

## Reference ファイル一覧

| ファイル | 役割・格納内容 | 読み込みタイミング |
| :--- | :--- | :--- |
| [references/story-and-visuals.md](./references/story-and-visuals.md) | 5種のストーリーテンプレート、時間/発話量計算、図解・表・コード変換基準、段階的開示テクニック | **Step 2（構成案作成時）** に必ず読む |
| [references/constraints.md](./references/constraints.md) | 定量 Lint ルール（TXT/TYP/LAY/COL/VIS/COD/MD）、モード別比較表、Marp/Slidev CSS・構文ガードレール | **Step 3（生成時）** および修正時に読む |
| [references/anti-patterns.md](./references/anti-patterns.md) | 技術発表特有の14アンチパターン（`AP-01`〜`AP-14`）検知シグナルと即時書き換え策 | **Step 3（生成時）** および P0/P1 修正時に読む |
| [references/review-rubric.md](./references/review-rubric.md) | Phase 1 機械 Lint ゲート、Phase 2 6軸ルーブリック、自律修正ループと出力スキーマ | **Step 4（レビュー・修正時）** に必ず読む |
