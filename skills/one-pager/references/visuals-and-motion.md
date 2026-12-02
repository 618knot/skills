# 挿絵の表現選定＆アニメーション判断リファレンス

ペライチ HTML における挿絵は「見栄えのために動かす」のではなく、**静止画で読めるものは静止画のまま保ち、時間軸・信号流・状態遷移が理解の核心である場合のみ節度あるアニメーションを付与する**。

---

## 1. Selective Motion Gate（アニメーション要否の3問ゲート）

図解を挿入する前に、以下の 3 問を順に確認する。**すべて Yes の場合のみ Animated、1つでも No なら Static** を選ぶ。

1. **Q1（時間軸・変化の必然性）**: その図の命題は「時間の経過・順序・分岐・状態変化」が主役か？
   - *No の例*: システムの静的レイヤー構成、コンポーネント間の依存関係、Before/After 構造比較、定量ベンチマーク棒グラフ → **Static SVG / HTML**。
2. **Q2（静止画に対する優位性）**: 番号付き矢印（`① → ② → ③`）だけの静止図では、往復・並列・分岐・変換の因果が直観しにくいか？
   - *No の例*: 2〜3ステップの直線パイプラインや単純な1対1呼出 → **Static SVG**。
3. **Q3（ページ全体の運動予算）**: このページ内の動く挿絵は、この図を含めて **2個以下** に収まるか？
   - *No の例*: すでに2個のアニメーション図がページ内にある → 最も重要な1〜2個だけを Animated にし、他は **Static SVG** へ落とす。

---

## 2. 頻出5大図解パターン（Static / Animated 共通骨格）

題材を単調な横一列の箱図に押し込めず、因果構造に応じて以下から選ぶ。すべて **`viewBox` 幅 `620〜720`、高さ `180〜320`** を目安とし、SVG 内 `<text>` は **`font-size="12"` 以上** に保つ（`viewBox` 幅が 800 を超えると縮小時に実効 `12px` 割れを起こすため禁止）。

| パターン | 向いている題材 | Static で十分なケース | Animated が活きるケース | 配線・レイアウト要諦 |
| :--- | :--- | :--- | :--- | :--- |
| **1. システム構成・リクエスト往復** | CDN/Cache、API Gateway、認証、Read/Write 分離 | 静的な責務配置や接続関係だけを示すとき | Cache Hit/Miss や Circuit Open など経路分岐を比較するとき | 3〜4ノードは横1列、5〜6ノードは2段グリッド。往路・復路は **`±8〜10px` 平行オフセット分離** |
| **2. 非同期キュー・ワーカー並列** | メッセージキュー、Webhook配信、DLQ | 同期境界とコンポーネント構成の概略のみ | `202` 即時応答と並列 Fan-out（同時 `<= 4`）の非同期性を対比するとき | Queue 内に可視スロット枠を描き、並列分岐は Common Fate または微小オフセットで表現 |
| **3. シーケンス図・縦タイムライン** | OAuth/OIDC、TLSハンドシェイク、2PC | 3段以内の単純な1対1呼出 | 3〜4アクター・3〜6段の往復と待機区間を順序立てて追わせるとき | 上部アクター固定＋縦破線＋薄いアクティベーション矩形、段ピッチ `38–44px` |
| **4. ステートマシン・状態遷移** | 接続状態、注文ライフサイクル、Circuit Breaker | 状態一覧と遷移条件の参照表で足りるとき | 障害発生→自動復旧など複数遷移の連鎖を直観化するとき | 初期 `●→` ＋ 3〜5状態、双方向は上下ベジェ（`Q`）分離、ガード条件は弧直近に固定 |
| **5. データ変換パイプライン** | コンパイラ、ETL、暗号化/署名、RAG | 各ステージの入力・出力例の並列対比のみ | パケットがステージ通過ごとに型・姿を変える過程を追わせるとき | 上段にステージ箱3〜4個、下段に各段階の具体ミニデータ例（`12px` mono）を常時並置 |

---

## 3. 静的挿絵（Static SVG）の設計ルール

1. **実寸 `viewBox` と可読サイズ**: `viewBox="0 0 680 220"`（標準高さ `180〜280px`）とし、SVG 内の `<text>` は **`font-size="12"` 以上** に保つ。
2. **Static-First 情報統合**: 独立した凡例ボックス（Legend）は作らず、番号（`①`, `②`）や役割ラベルを配線・ノードの直近に配置する。
3. **色覚多様性対応**: 実線と破線、太さ、矢印形状、テキストバッジを併用し、色単独で意味を伝えない。
4. **アクセシビリティ**: `<svg role="img" aria-labelledby="fig1-title fig1-desc">` に `<title>` と `<desc>` を付与し、SVG テキストに `user-select: none` を付けない。

### 静的 SVG スニペット例（責務分離・構造図）

```html
<figure class="op-figure">
  <svg viewBox="0 0 680 180" role="img" aria-labelledby="s1-t s1-d">
    <title id="s1-t">同期APIと非同期ワーカーの責務分離</title>
    <desc id="s1-d">APIサーバーはジョブをキューへ投入して即時202を返し、ワーカーがバックグラウンドで重い処理を実行する。</desc>
    <defs>
      <marker id="arrow-solid" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse">
        <path d="M 0 1 L 10 5 L 0 9 z" fill="var(--primary, light-dark(#1d4ed8, #60a5fa))" />
      </marker>
    </defs>

    <!-- ノード -->
    <rect x="24" y="54" width="130" height="64" rx="8" class="op-node" />
    <text x="89" y="83" text-anchor="middle" class="op-node-title">Client</text>
    <text x="89" y="102" text-anchor="middle" class="op-node-sub">POST /export</text>

    <rect x="214" y="54" width="140" height="64" rx="8" class="op-node op-node--accent" />
    <text x="284" y="83" text-anchor="middle" class="op-node-title">API Server</text>
    <text x="284" y="102" text-anchor="middle" class="op-node-sub">即時 202 Accepted</text>

    <rect x="414" y="54" width="110" height="64" rx="8" class="op-node" />
    <text x="469" y="83" text-anchor="middle" class="op-node-title">Queue</text>
    <text x="469" y="102" text-anchor="middle" class="op-node-sub">Buffer</text>

    <rect x="564" y="54" width="96" height="64" rx="8" class="op-node" />
    <text x="612" y="83" text-anchor="middle" class="op-node-title">Worker</text>
    <text x="612" y="102" text-anchor="middle" class="op-node-sub">非同期実行</text>

    <!-- 配線と直近ラベル -->
    <line x1="154" y1="76" x2="212" y2="76" class="op-edge" marker-end="url(#arrow-solid)" />
    <text x="183" y="68" text-anchor="middle" class="op-edge-label">① 依頼</text>

    <line x1="212" y1="98" x2="156" y2="98" class="op-edge op-edge--dashed" marker-end="url(#arrow-solid)" />
    <text x="183" y="116" text-anchor="middle" class="op-edge-label">② 202</text>

    <line x1="354" y1="86" x2="412" y2="86" class="op-edge" marker-end="url(#arrow-solid)" />
    <text x="383" y="76" text-anchor="middle" class="op-edge-label">③ Enqueue</text>

    <line x1="524" y1="86" x2="562" y2="86" class="op-edge" marker-end="url(#arrow-solid)" />
  </svg>
  <figcaption class="op-figcaption">重い処理を Worker へ逃がし、API 応答を一定時間内に保つ基本構造</figcaption>
</figure>
```

---

## 4. 動く挿絵（Animated Inline SVG）の設計ルール

アニメーションを採用する場合も、ペライチ資料の読解を邪魔しないよう以下を厳守する。

1. **Static Backbone, Moving Signal**: 箱・配線・番号ラベルの座標は完全固定。どの瞬間にスクリーンショットを撮っても 100% 意味が通る骨格にする。
2. **Single-Wave Cadence + Rest Dwell & Progressive Path**: 1トランザクションが順方向に流れて完了（通過済みエッジに点灯履歴を残し、Rest Dwell 後に静かにリセット）した後、**`1200〜1800ms` の完全静止休止**を挟む。非選択側の経路は完全消去せず `opacity: 0.22` の薄いコンテキストとして残す。Marching Ants や常時スピナーは禁止。
3. **Micro-Toggle Only**: スリムヘッダー右上に **2〜3個以内のシナリオ切替ピル**（例：`Cache Hit` / `Cache Miss`）と **`⏸ 停止 / ▶ 再開` トグルボタン**（`<button type="button" aria-pressed="...">`）のみを置く。シークバーや字幕ボックスは置かない。
4. **省電力＆アクセシビリティ自動切替**:
   - `IntersectionObserver` で画面外に出た図解の `requestAnimationFrame` を自動停止する。
   - `prefers-reduced-motion: reduce` 検知時、および `@media print` 時は `.is-static` 状態（信号玉を隠し、矢印と番号だけで読める静的完成表示）へ切り替える。

### 図解共通 CSS（`layout-and-css.md` の `<style>` に追記）

```css
.op-figure {
  margin: 0;
  border: 1px solid var(--border, light-dark(#cbd5e1, #3f3f46));
  border-radius: 10px;
  background: var(--background, light-dark(#f8fafc, #09090b));
  padding: 10px 12px;
  display: flex;
  flex-direction: column;
  gap: 8px;
}
.op-fig-head {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  padding-bottom: 6px;
  border-bottom: 1px solid var(--border, light-dark(#e2e8f0, #27272a));
}
.op-fig-title {
  font-size: 13px;
  font-weight: 600;
}
.op-controls {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}
.op-pill {
  min-block-size: 24px;
  min-inline-size: 24px;
  padding: 3px 10px;
  border-radius: 9999px;
  border: 1px solid var(--border, light-dark(#94a3b8, #52525b));
  background: var(--card, light-dark(#ffffff, #18181b));
  color: var(--foreground, light-dark(#0f172a, #f4f4f5));
  font-size: 12px;
  font-weight: 500;
  cursor: pointer;
  user-select: none;
}
.op-pill[aria-pressed="true"] {
  background: var(--primary, light-dark(#1d4ed8, #2563eb));
  color: var(--primary-foreground, #ffffff);
  border-color: transparent;
  font-weight: 600;
}
.op-pill:focus-visible {
  outline: 2px solid var(--primary, light-dark(#1d4ed8, #60a5fa));
  outline-offset: 2px;
}
.op-figure svg {
  width: 100%;
  height: auto;
  display: block;
}
.op-node {
  fill: var(--card, light-dark(#ffffff, #18181b));
  stroke: var(--border, light-dark(#94a3b8, #52525b));
  stroke-width: 1.5;
  transition: stroke 0.25s ease, fill 0.25s ease;
}
.op-node.is-active, .op-node--accent {
  stroke: var(--primary, light-dark(#1d4ed8, #60a5fa));
  stroke-width: 2.2;
}
.op-node-title {
  font-size: 13px;
  font-weight: 700;
  fill: var(--foreground, light-dark(#0f172a, #f4f4f5));
}
.op-node-sub {
  font-size: 12px;
  fill: var(--muted-foreground, light-dark(#475569, #a1a1aa));
}
.op-edge {
  stroke: var(--border, light-dark(#94a3b8, #71717a));
  stroke-width: 2;
  fill: none;
}
.op-edge--dashed { stroke-dasharray: 5 4; }
.op-edge.is-lit {
  stroke: var(--primary, light-dark(#1d4ed8, #60a5fa));
  stroke-width: 2.6;
}
.op-edge.is-muted {
  opacity: 0.22;
}
.op-edge-label {
  font-size: 12px;
  font-weight: 600;
  fill: var(--foreground, light-dark(#1e293b, #e4e4e7));
}
.op-token {
  fill: var(--primary, light-dark(#1d4ed8, #60a5fa));
}
.op-figure.is-static .op-token { display: none; }
.op-figcaption {
  font-size: 12.5px;
  color: var(--muted-foreground, light-dark(#475569, #a1a1aa));
}
@media print {
  .op-token { display: none !important; }
}
```

### 最小 Single-Wave + Rest Dwell 実装パターン（JS）

```html
<script>
(() => {
  const figure = document.getElementById('flow-fig');
  if (!figure) return;

  const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  const toggleBtn = figure.querySelector('[data-action="toggle"]');
  const pills = [...figure.querySelectorAll('[data-scenario]')];
  const token = figure.querySelector('.op-token');
  const edges = {
    req: figure.querySelector('[data-edge="req"]'),
    hit: figure.querySelector('[data-edge="hit"]'),
    miss: figure.querySelector('[data-edge="miss"]')
  };

  let scenario = 'hit'; // 'hit' | 'miss'
  let paused = reduced;
  let visible = true;
  let elapsed = 0;
  let lastTs = null;

  const WAVE_MS = 1800;
  const DWELL_MS = 1400; // 1200-1800ms Rest Dwell

  function applyStatic() {
    figure.classList.add('is-static');
    const activeEdges = scenario === 'hit' ? [edges.req, edges.hit] : [edges.req, edges.miss];
    Object.values(edges).forEach(el => {
      if (!el) return;
      el.classList.toggle('is-lit', activeEdges.includes(el));
      el.classList.toggle('is-muted', !activeEdges.includes(el));
    });
  }

  function renderFrame(ms) {
    if (paused) { applyStatic(); return; }
    figure.classList.remove('is-static');
    const cycle = ms % (WAVE_MS + DWELL_MS);
    const activeEdges = scenario === 'hit' ? [edges.req, edges.hit] : [edges.req, edges.miss];

    Object.values(edges).forEach(el => {
      if (!el) return;
      el.classList.remove('is-lit');
      el.classList.toggle('is-muted', !activeEdges.includes(el));
    });
    if (cycle >= WAVE_MS) {
      token.setAttribute('opacity', '0');
      return;
    }
    const p = cycle / WAVE_MS;
    const idx = Math.min(activeEdges.length - 1, Math.floor(p * activeEdges.length));
    const localP = (p * activeEdges.length) - idx;
    activeEdges.slice(0, idx + 1).forEach(el => el && el.classList.add('is-lit')); // Progressive Path 履歴
    const path = activeEdges[idx];
    if (path && typeof path.getTotalLength === 'function') {
      const len = path.getTotalLength();
      const pt = path.getPointAtLength(len * localP);
      token.setAttribute('cx', pt.x.toFixed(1));
      token.setAttribute('cy', pt.y.toFixed(1));
      token.setAttribute('opacity', '1');
    }
  }

  function tick(ts) {
    if (lastTs !== null) {
      const dt = Math.min(100, ts - lastTs); // dt <= 100ms クランプ
      if (!paused && visible) elapsed += dt;
    }
    lastTs = ts;
    renderFrame(elapsed);
    if (!paused && visible) requestAnimationFrame(tick);
  }

  function syncUI() {
    pills.forEach(b => b.setAttribute('aria-pressed', String(b.dataset.scenario === scenario)));
    if (toggleBtn) {
      toggleBtn.setAttribute('aria-pressed', String(paused));
      toggleBtn.textContent = paused ? '▶ 再開' : '⏸ 停止';
    }
    renderFrame(elapsed);
  }

  pills.forEach(btn => btn.addEventListener('click', () => {
    scenario = btn.dataset.scenario;
    elapsed = 0;
    syncUI();
  }));

  toggleBtn?.addEventListener('click', () => {
    paused = !paused;
    lastTs = null;
    syncUI();
    if (!paused && visible) requestAnimationFrame(tick);
  });

  const io = new IntersectionObserver(entries => {
    visible = entries[0]?.isIntersecting ?? true;
    if (!paused && visible) { lastTs = null; requestAnimationFrame(tick); }
  }, { threshold: 0.1 });
  io.observe(figure);

  syncUI();
  if (!paused) requestAnimationFrame(tick);
})();
</script>
```
