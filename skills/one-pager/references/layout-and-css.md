# ペライチ HTML レイアウト & Vanilla CSS リファレンス

本ドキュメントは、スライド密度の情報設計を縦スクロール型の単一自己完結 HTML（ペライチ）として出力するための標準 CSS 骨格とレイアウトコンポーネントを提供する。

---

## 1. 環境互換と CSS 設計の絶対ルール

1. **完全ゼロ依存**: 外部 `<script>` / `<link>`（Tailwind CDN、Google Fonts、アイコンフォント等）を一切含めない。標準 `<style>`（Vanilla CSS）のみで完結させる。
2. **`:root` 非汚染**: `:root` に `--background`, `--card`, `--border`, `--foreground`, `--primary` 等のホスト注入変数名を**絶対に再定義しない**。必要なフォールバックは各ルール内で `var(--card, light-dark(#ffffff, #18181b))` のように書くか、`--op-*` プレフィックス付きの別名変数のみを使う。
3. **高さ崩壊防止**: `body` やメインコンテナに `100vh` / `min-height: 100vh` / `height: 100%` を指定しない。コンテンツ量に応じた自然な縦伸びにする。
4. **表示切替**: Tailwind の `.hidden` は使わず、HTML 標準の `hidden` 属性と `[hidden] { display: none !important; }` を使う。
5. **印刷・インライン埋め込み両対応**:
   - `body.is-inline` で透過埋め込みに対応。
   - `@media print` で不要なボタンを隠し、各セクションが途中で不自然に切れないよう `break-inside: avoid` を適用する。

---

## 2. 標準 HTML/CSS 骨格テンプレート

```html
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>資料タイトル</title>
  <style>
    html {
      color-scheme: light dark;
      scroll-behavior: smooth;
    }
    html.light { color-scheme: light; }
    html.dark { color-scheme: dark; }

    [hidden] { display: none !important; }
    *, *::before, *::after { box-sizing: border-box; }

    body {
      margin: 0;
      padding: 24px 16px 48px;
      background: var(--background, light-dark(#f8fafc, #09090b));
      color: var(--foreground, light-dark(#0f172a, #f4f4f5));
      font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", "Hiragino Kaku Gothic ProN", "Noto Sans JP", sans-serif;
      font-size: 15px;
      line-height: 1.65;
      -webkit-font-smoothing: antialiased;
    }
    body.is-inline {
      background: transparent;
      padding: 0;
    }

    .op-page {
      max-width: 920px;
      margin: 0 auto;
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    /* Hero / 結論サマリー帯 */
    .op-hero {
      background: var(--card, light-dark(#ffffff, #18181b));
      border: 1px solid var(--card-border, var(--border, light-dark(#cbd5e1, #3f3f46)));
      border-top: 4px solid var(--primary, light-dark(#1d4ed8, #60a5fa));
      border-radius: 12px;
      padding: 24px 24px 20px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    }
    .op-meta {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 8px;
      font-size: 12px;
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
    }
    .op-badge {
      display: inline-block;
      padding: 2px 10px;
      border-radius: 9999px;
      font-size: 12px;
      font-weight: 600;
      background: var(--secondary, light-dark(#eff6ff, #1e293b));
      color: var(--primary, light-dark(#1d4ed8, #93c5fd));
      border: 1px solid var(--border, light-dark(#bfdbfe, #334155));
    }
    .op-hero h1 {
      margin: 0;
      font-size: clamp(22px, 3vw, 28px);
      line-height: 1.3;
      letter-spacing: -0.01em;
    }
    .op-hero-lede {
      margin: 0;
      font-size: 16px;
      color: var(--muted-foreground, light-dark(#334155, #d4d4d8));
      max-width: 65ch;
    }
    .op-tldr {
      margin-top: 4px;
      padding: 12px 16px;
      border-radius: 8px;
      background: var(--secondary, light-dark(#f1f5f9, #27272a));
      border-left: 3px solid var(--primary, light-dark(#1d4ed8, #60a5fa));
      font-size: 14px;
    }
    .op-tldr strong {
      color: var(--primary, light-dark(#1d4ed8, #93c5fd));
    }

    /* セクション（1セクション = 1スライド相当の情報チャンク） */
    .op-section {
      background: var(--card, light-dark(#ffffff, #18181b));
      border: 1px solid var(--card-border, var(--border, light-dark(#cbd5e1, #3f3f46)));
      border-radius: 12px;
      padding: 20px 24px;
      display: flex;
      flex-direction: column;
      gap: 14px;
    }
    .op-section-head {
      display: flex;
      flex-direction: column;
      gap: 6px;
      border-bottom: 1px solid var(--border, light-dark(#e2e8f0, #27272a));
      padding-bottom: 10px;
    }
    .op-section-title-row {
      display: flex;
      align-items: baseline;
      gap: 10px;
    }
    .op-sec-num {
      flex-shrink: 0;
      font-size: 12px;
      font-weight: 700;
      font-variant-numeric: tabular-nums;
      padding: 2px 8px;
      border-radius: 6px;
      background: var(--secondary, light-dark(#f1f5f9, #27272a));
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
    }
    .op-section h2 {
      margin: 0;
      font-size: 19px;
      line-height: 1.35;
    }
    .op-lede {
      margin: 0;
      font-size: 14px;
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
      max-width: 65ch;
    }

    /* 箇条書き（最大3〜4項目・短く保つ） */
    .op-list {
      margin: 0;
      padding-left: 20px;
      display: flex;
      flex-direction: column;
      gap: 6px;
      max-width: 65ch;
    }
    .op-list li::marker {
      color: var(--primary, light-dark(#1d4ed8, #60a5fa));
      font-weight: 700;
    }

    /* メトリックカード（Big Number） */
    .op-metrics {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
      gap: 12px;
    }
    .op-metric-card {
      padding: 14px 16px;
      border-radius: 10px;
      background: var(--secondary, light-dark(#f8fafc, #27272a));
      border: 1px solid var(--border, light-dark(#e2e8f0, #3f3f46));
      display: flex;
      flex-direction: column;
      gap: 4px;
    }
    .op-metric-label {
      font-size: 12px;
      font-weight: 600;
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
    }
    .op-metric-value {
      font-size: 26px;
      font-weight: 700;
      line-height: 1.2;
      font-variant-numeric: tabular-nums;
      color: var(--primary, light-dark(#1d4ed8, #60a5fa));
    }
    .op-metric-sub {
      font-size: 12px;
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
    }

    /* 2カラム比較・Before/After */
    .op-grid-2 {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 12px;
    }
    .op-box {
      padding: 14px 16px;
      border-radius: 10px;
      border: 1px solid var(--border, light-dark(#e2e8f0, #3f3f46));
      background: var(--secondary, light-dark(#f8fafc, #27272a));
    }
    .op-box h3 {
      margin: 0 0 8px;
      font-size: 14px;
      font-weight: 700;
    }
    .op-box--accent {
      border-color: var(--primary, light-dark(#1d4ed8, #60a5fa));
      background: light-dark(#eff6ff, #172554);
    }

    /* 比較テーブル（最大4〜5列推奨） */
    .op-table-wrap {
      overflow-x: auto;
      border: 1px solid var(--border, light-dark(#cbd5e1, #3f3f46));
      border-radius: 8px;
    }
    .op-table {
      width: 100%;
      border-collapse: collapse;
      font-size: 13.5px;
      text-align: left;
    }
    .op-table th, .op-table td {
      padding: 10px 12px;
      border-bottom: 1px solid var(--border, light-dark(#e2e8f0, #27272a));
      vertical-align: top;
    }
    .op-table th {
      font-size: 12.5px;
      font-weight: 700;
      background: var(--secondary, light-dark(#f1f5f9, #27272a));
      color: var(--foreground, light-dark(#0f172a, #f4f4f5));
    }
    .op-table tr:last-child td { border-bottom: none; }
    .op-table .is-best {
      font-weight: 700;
      color: var(--primary, light-dark(#1d4ed8, #93c5fd));
    }

    /* ハイライト付きコードブロック */
    .op-code {
      margin: 0;
      padding: 12px 14px;
      border-radius: 8px;
      background: light-dark(#0f172a, #111113);
      color: #e2e8f0;
      font-family: ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace;
      font-size: 13px;
      line-height: 1.55;
      overflow-x: auto;
    }
    .op-code-line { display: block; padding: 0 6px; border-radius: 3px; }
    .op-code-line.is-dim { opacity: 0.45; }
    .op-code-line.is-focus {
      background: rgba(96, 165, 250, 0.22);
      border-left: 3px solid #60a5fa;
      padding-left: 8px;
    }

    /* Appendix 折りたたみ（補足ログ・厳密値・詳細リンク用） */
    .op-appendix {
      border: 1px dashed var(--border, light-dark(#cbd5e1, #3f3f46));
      border-radius: 10px;
      padding: 12px 16px;
      font-size: 13.5px;
      color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
    }
    .op-appendix summary {
      cursor: pointer;
      font-weight: 600;
      color: var(--foreground, light-dark(#0f172a, #f4f4f5));
    }

    /* 印刷・PDF保存最適化 */
    @media print {
      body {
        background: #ffffff !important;
        color: #0f172a !important;
        padding: 0;
        font-size: 11pt;
      }
      .op-hero, .op-section {
        break-inside: avoid;
        box-shadow: none;
        border-color: #cbd5e1;
        background: #ffffff !important;
      }
      .op-controls { display: none !important; }
    }
  </style>
</head>
<body>
  <main class="op-page">
    <!-- Hero -> Sections -> Optional Appendix -->
  </main>
</body>
</html>
```

---

## 3. ペライチ HTML のアンチパターンと対策（`tech-slides` 基準の翻案）

| アンチパターン | 検知シグナル（NG例） | 対策（書き換えアクション） |
| :--- | :--- | :--- |
| **Blog-Prose 化** | 1セクションに 500字超の長文や 6〜10行の段落が続き、スライド的な一覧性が失われる | Lede（1文30〜50字）＋図・表・2カラム・メトリックカードへ変換し、1セクション 100〜400字に収める |
| **Bullet-Riddled Corpse** | 5〜8個以上の長い箇条書きが連続する | 最大 **3〜4項目** の体言止め／短文に圧縮し、比較や手順は表・図解・ステップカードへ変換する |
| **コードの壁（Wall of Code）** | `import` やボイラープレートを含む 20行超の生コード貼付 | `// ...` で省略し **10〜15行（最大20行）** に圧縮。`.is-focus` / `.is-dim` で注目行のみ強調する |
| **Chartjunk & NG グラフ** | 3D棒グラフ、円/ドーナツグラフ、二重Y軸、離れた凡例ボックス | 棒グラフ／折れ線グラフ＋**直接ラベル＋1色強調**（他はグレー）に置換し、Data-ink ratio **80%以上** を保つ |
| **色単独の意味伝達** | 赤緑の色分けだけで OK/NG や優劣を示す、高彩度原色のハレーション | 彩度を抑えた 3〜4色パレット（コントラスト `>= 4.5:1`）にし、必ず太字・アイコン・線種・ラベルを併用する |
| **記述的タイトル** | `<h2>2. 仕組み</h2>` のように結論が分からない | `<h2>2. 非同期キュー分離でピーク時のタイムアウトを解消</h2>` のようにアクションタイトル化する |
| **過度なカード入れ子・16:9固定** | カードの多重入れ子や `height: 540px` 固定による文字溢れ | 1セクション1カード枠＋8px倍数グリッド（`gap: 12px / 20px`）とし、高さは必ず `auto` にする |
| **詳細の詰め込みすぎ** | 例外条件やベンチマーク測定条件を本文に長々と書く | 本編には丸めた要旨だけ置き、厳密な条件や代替案ログは末尾 `<details class="op-appendix">` に退避する |
