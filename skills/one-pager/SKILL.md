---
name: one-pager
description: >-
  Design and build self-contained, single-page HTML briefs ("one-pagers") with slide-level information density, crisp visual hierarchy, and selective diagram animation.
  Use whenever the user wants slide-like conciseness in a scrollable single HTML page rather than a slide deck (e.g., "スライドくらいの情報量でペライチHTMLにして", "1ページ完結のWeb資料を作って", "設計共有や解説をペライチのHTMLにまとめたい", "ブログほど長くなくスライドより一覧性のあるHTML資料").
  Combines Infodeck-level quantitative constraints (one message per section, horizontal/vertical logic, Chartjunk prevention) with a strict judgment gate that keeps static comparisons static and animates illustrations only when motion clarifies flow or state transitions.
  Do NOT use for Marp/Slidev presentation decks (use tech-slides), standalone inline diagram embeds (use animated-diagram), multi-act narrated theaters (use explanatory-animation), or hands-on parameter sandboxes (use interactive-explanation).
---

# One-Pager HTML Skill

`tech-slides`（Infodeck / 設計レビューモード）の**高密度・低冗長（1セクション＝1メッセージ、3秒で要旨が掴める）**な定量設計と、`animated-diagram` の**認知科学に基づく節度ある図解設計**を融合し、ページ送りのない**縦スクロール型の単一自己完結 HTML（ペライチ）**として設計・生成・監査するスキル。

> [!IMPORTANT]
> **マルチ環境互換（Claude Artifacts / Claude Code / Antigravity / 単体ブラウザ / 印刷）の必須制約**
> 1. **完全ゼロ依存・外部CDN全面禁止**: Tailwind CDN を含む外部 CSS・フォント・JS ライブラリ（GSAP / D3 / Mermaid CDN 等）の `<script>` / `<link>` を一切読み込まない。単一 `.html` 内の **標準 `<style>`（Vanilla CSS）＋インライン SVG / 最小限の Vanilla JS** のみで完結させる。
> 2. **`:root` 非汚染＆セマンティックテーマ変数**: `:root` に `--background` や `--card` 等のホスト変数名を再定義しない。`html { color-scheme: light dark; }` を設定し、各要素の CSS ルール内で `var(--card, light-dark(#ffffff, #18181b))` のようにフォールバックする。
> 3. **高さ崩壊防止**: トップレベル要素への `100vh` / `min-height: 100vh` / `height: 100%` 依存を禁止し、コンテンツ主導の高さにする。インライン埋め込み用に `body.is-inline { background: transparent; padding: 0; }` を備える。

---

## 1. ペライチ HTML の 4 大設計原則

1. **Slide-Density, Not Blog-Prose（スライド密度・定量ガードレール）**
   - 段落を連ねるブログ記事や仕様書にしない。各セクション（`<section>`）を「1枚のスライド」と見なし、**アクションタイトル（結論を言い切る見出し：30字以内推奨）＋ Lede（1文30〜50字の要約）＋ 視覚チャンク（図解・比較表・メトリックカード・短コード・箇条書き）**で構成する。
   - **定量予算**:
     - セクション数：**5〜8セクション（上限10）** / 全体読了時間 **2〜4分**。
     - 1セクション文字数：**日本語 100〜400字（上限500字）**、1行幅 **`max-width: 65ch`**（全角40字前後）。
     - 1セクション内の視覚チャンク：**3〜5個（上限7個）**、箇条書き：**最大3〜4項目**（ネスト最大3階層・短い体言止めまたは1文）。
     - コードブロック：**10〜15行（最大20行）**、無関係なボイラープレートは `// ...` で省略し、注目行のみハイライト（非注目行は減光）。
     - 余白は **8px 倍数グリッド**（`8, 16, 24px`）で統一し、見出しは `h1`〜`h3` のみ使用する。
2. **Horizontal & Vertical Logic + 禁止表現の排除**
   - **水平論理**: ページの先頭から末尾まで**各セクションの見出しだけを通読してストーリーが一本通る**こと（「概要」「ベンチマーク」などの記述的見出しは禁止し、「非同期化でレイテンシを62%削減」のように結論を書く）。
   - **垂直論理**: 各セクション内の図・表・コードは、その見出しを証明する要素だけを残し、厳密なベンチマーク条件や代替案ログは末尾の **Appendix（`<details>` 折りたたみ）** へ分離する。
   - **配色と禁止グラフ**: **3〜4色以内**（無彩色グレー除く）・1セクションの強調色は原則1色。色単独での意味伝達（赤緑のみ等）を禁止しラベル・線種・形状を併用する。**3Dグラフ・円グラフ・ドーナツグラフ・二重Y軸グラフ**は使用禁止（棒グラフ・折れ線グラフ＋直接ラベル＋1色強調を使う）。
3. **Selective Motion Gate（挿絵アニメーションの厳格な要否判断）**
   - **なんでもかんでも動かさない**。挿絵ごとに以下の判断ゲートを通し、不要なアニメーションを徹底排除する。
   - **静的 SVG / HTML を選ぶもの（アニメーション禁止）**:
     - 静的な構造・レイヤー構成・分類図・Before/After の並列比較（動きがあると視線往復による比較を阻害する）。
     - 定量グラフ・比較表・Big Number メトリックカード。
     - 装飾目的のフェードイン、バウンス（Squash & Stretch）、常時浮遊・点滅、スクロール連動の過剰な演出。
   - **アニメーションを採用するもの（動きが理解の本質を助ける場合のみ）**:
     - リクエスト往復・キャッシュヒット/ミス・認証ハンドシェイクなどの**時系列通信**。
     - 非同期キュー・ファンアウト・リトライ/フォールバックなどの**並列・分岐フロー**。
     - ステートマシンの**状態遷移**、またはステージ通過による**データ変換パイプライン**。
   - **採用時の節度ルール**:
     - 1ページ内の動く挿絵は **原則 1〜2個まで**（同時独立移動トークン `<= 4`）。
     - **Static Backbone, Moving Signal**（骨格と番号ラベルは完全固定）、**Single-Wave + Rest Dwell（`1200〜1800ms` 休止）**、**Progressive Path**（通過エッジ発光）、**Marching Ants（点線の常時行進）禁止**。
     - ヘッダーの **2〜3個以内のシナリオ切替ピル** と **`⏸ 停止 / ▶ 再開`** のみを置き、シークバーや字幕ボックスは置かない。`IntersectionObserver` で画面外は自動停止し、`prefers-reduced-motion: reduce` と `@media print` では静的完成表示に切り替える。
4. **Scannability & Print-Ready（一覧性と印刷互換）**
   - Hero 帯には **タイトル・1行サブタイトル・結論サマリー（TL;DR または主要 KPI 3点）** を置き、ファーストビューで全体像が掴めるようにする。
   - `@media print` で操作ピルを非表示・動く挿絵を静的完成状態にし、そのまま PDF 保存や印刷配布にも耐える品質にする。

---

## 2. 実行ワークフロー（4-Step Workflow）

### Step 1: 目的整理とストーリー骨格（水平論理）の設計
1. ユーザー入力から **目的・対象読者・前提知識・持ち帰り（Takeaway）** を把握する。
2. 以下のいずれかの構成骨格を選び、**5〜8セクションのアクションタイトル一覧** を先に組み立て、見出しだけで話が通じるか（水平論理）検証する。
   - **問題解決・設計共有型（PREP / 空・雨・傘）**: 結論と狙い → 現状の課題 → 仕組み・アーキテクチャ → 比較・トレードオフ → 検証結果/リスク → 次のアクション
   - **比較・選定レポート型**: 結論（推奨案） → 評価軸 → 比較マトリクス → 決定打となった根拠 → 採用時の注意点
   - **仕組み・技術解説型**: 何が嬉しいか（Before/After） → 全体像 → 核心メカニズム → 具体例/コード → まとめ・適用条件
   - **定量分析・改善報告型（Dykes Data Arc）**: 前提 → 異常値/課題フック → 検証データ → 核心原因（Aha） → 対策と効果

### Step 2: 視覚表現の割当とアニメーション判断ゲート
長文や長い箇条書きを避け、情報の性質に応じて視覚表現へ変換し、図解ごとに **Static / Animated の判定** を行う。

| 入力情報の性質 | 推奨表現 | 挿絵アニメーション判定 |
| :--- | :--- | :--- |
| 単一の重要 KPI・改善インパクト | メトリックカード（Big Number 2〜4枚） | **Static**（丸めた数値＋単位・比較対象） |
| 選択肢評価・Before/After 比較 | 比較テーブル（4〜5列以内）or 2カラム対比 | **Static**（推奨案・優位セルのみ1色強調） |
| 定量推移・ベンチマーク | 棒グラフ / 折れ線グラフ（直接ラベル・1色強調） | **Static**（3D・円/ドーナツ・二軸は禁止） |
| 静的構造・責務境界・直線手順 | 静的インライン SVG アーキテクチャ図 | **Static**（番号・ラベル直近配置、凡例廃止） |
| リクエスト往復・状態遷移・非同期流 | 動くインライン SVG（Single-Wave + Rest Dwell） | **Animated（要所のみ・1ページ1〜2個まで）** |
| 実装ポイント・API 構文 | ハイライト付き短コード（10〜15行、最大20行） | **Static**（`.is-focus` / `.is-dim` 対比） |

### Step 3: ペライチ HTML の実装
1. **[references/layout-and-css.md](./references/layout-and-css.md)** を読み込み、`:root` 非汚染 Vanilla CSS 骨格、タイポグラフィ、各種コンポーネント、`@media print` ルール、およびペライチ特有のアンチパターン回避を適用する。
2. 図解（静的・動的）を含む場合は、**[references/visuals-and-motion.md](./references/visuals-and-motion.md)** を読み込み、5大図解パターンのレイアウト原則（`viewBox` 幅 `620〜720`、往復線 `±8〜10px` 分離）と Single-Wave + Rest Dwell 決定論エンジンを組み込む。

### Step 4: 出力前 8項目自己監査ゲート（自律修正）
出力直前に以下の8項目を検査し、1項目でも違反があれば該当箇所を修正してから出力する。

- [ ] **監査1（スライド密度・脱長文）**: 各セクションが「アクションタイトル（30字以内推奨）＋Lede＋視覚チャンク（3〜5個）」になっており、1セクション500字超の長文や5項目超の長い箇条書き、20行超の生コードがないか。
- [ ] **監査2（水平論理・禁止表現ゼロ）**: 全セクションの見出しだけを通読して筋が通り、3D/円/ドーナツ/二軸グラフや色単独の意味伝達がないか。
- [ ] **監査3（アニメーション節度）**: 動く挿絵は本当に動きが必要な箇所（フロー・状態遷移・往復通信）だけに限定され、1ページあたり1〜2個以内に収まっているか。装飾アニメや Marching Ants がゼロか。
- [ ] **監査4（Single-Wave & 静止フォールバック）**: 動く挿絵は `1200〜1800ms` の Rest Dwell、シナリオピル（2〜3個）＋ `⏸/▶` ボタン、`IntersectionObserver`、`prefers-reduced-motion: reduce` 静的表示を備えているか。
- [ ] **監査5（図解可読性＆配線分離）**: SVG `viewBox` 幅が `620〜720`（SVG文字 `>= 12px`）、往復線が `±8〜10px` 分離され、独立凡例ボックスではなく直近ラベルで統合されているか。
- [ ] **監査6（ゼロ依存 Vanilla CSS & `:root` 非汚染）**: Tailwind CDN を含む外部 `<script>` / `<link>` がゼロで、`:root` にホスト変数名（`--background`, `--card`, `--foreground` 等）を定義せず、`light-dark()` フォールバックでライト/ダーク双方 `>= 4.5:1` のコントラストが確保されているか。
- [ ] **監査7（高さ崩壊防止 & アクセシビリティ）**: `100vh` / `min-height: 100vh` / `height: 100%` 依存がなく、SVG に `role="img"`＋`<title>`/`<desc>`、ボタンに `min-block-size: 24px`＋`aria-pressed`＋`:focus-visible` が備わり、本文・図内テキストに `user-select: none` が付いていないか。
- [ ] **監査8（印刷・インライン互換）**: `@media print` で操作UIが隠れ静的表示で印刷でき、`body.is-inline` にも対応しているか。

---

## 3. Reference ファイル一覧

| ファイル | 内容 | 読み込みタイミング |
| :--- | :--- | :--- |
| [references/layout-and-css.md](./references/layout-and-css.md) | ペライチ HTML 完全 CSS 骨格、`:root` 非汚染テーマ変数、セクション・カード・表・コード・印刷・インライン用スタイル、ペライチ版アンチパターン集 | **Step 3（HTML 実装時）** に必ず読む |
| [references/visuals-and-motion.md](./references/visuals-and-motion.md) | 挿絵の Static vs Animated 判定チェック、5大図解パターン設計仕様、静的 SVG パターン、Single-Wave + Rest Dwell + Progressive Path 最小エンジン | **Step 2〜3（図解・アニメーション設計時）** に読む |
