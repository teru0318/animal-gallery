# Animal Gallery — ポートフォリオサイト

AIが生成したかわいい動物イラスト（12枚）を掲載するポートフォリオサイト。
GitHub Pages でホスティング: https://teru0318.github.io/animal-gallery/

---

## プロジェクト構成

```
portfolio/
  index.html               # メインHTML（カードはJSで動的生成）
  style.css                # デザイントークン準拠のスタイル
  images/
    portfolio/             # 動物イラスト12枚（JPG）
  .claude/
    commands/review.md     # /review スラッシュコマンド
    hooks/review-check.sh  # Write/Edit前の自動チェック
    settings.json          # hookの設定
```

---

## デザインシステム（YAML設計書より抜粋）

テーマ名: **Warm Elegant Minimal**
ムード: 温かみ・エレガント・ミニマル・フェミニン・エディトリアル

### カラートークン（CSS変数と対応）

| CSS変数 | 値 | 用途 |
|---------|-----|------|
| `--color-primary` | `#e8a4b8` | ローズピンク（メインアクセント） |
| `--color-primary-dark` | `#d48fa3` | hover/emphasis |
| `--color-accent-soft` | `#fff0f3` | バッジ背景・薄ピンク |
| `--color-bg-primary` | `#ffffff` | メイン背景 |
| `--color-bg-secondary` | `#fafafa` | カード背景 |
| `--color-bg-warm` | `#faf9f5` | セクション背景 |
| `--color-text-primary` | `#333333` | 本文テキスト |
| `--color-text-secondary` | `#888888` | サブテキスト |
| `--color-border` | `#eeeeee` | ボーダー |

### タイポグラフィ

- フォント: `'Noto Serif JP', serif`（Google Fonts）
- h1: 32px / weight 400 / letter-spacing 0.15em
- h2: 24px / weight 700 / letter-spacing 0.05em
- body: 16px / line-height 1.8

### レイアウト

- max-width: 1200px
- グリッド: 3列（tablet: 2列 / mobile: 1列）
- カードgap: 24px
- セクション padding: 80px 0

### コンポーネント仕様

| コンポーネント | 仕様 |
|----------------|------|
| カード hover | `translateY(-4px)` + `rgba(0,0,0,0.08) 0 2px 8px` |
| ボタン | `border-radius: 50px`（pill形状） |
| モーダル overlay | `rgba(0,0,0,0.4)` |
| モーダル背景 | `rgba(255,255,255,0.97)` |
| モーダル shadow | `0 30px 80px rgba(0,0,0,0.1)` |
| アニメーション | `0.3s cubic-bezier(0.4,0,0.2,1)` |
| バッジ | pill shape / `#fff0f3` bg / `#e8a4b8` text |

### 禁止事項

- ネオン・ハイコントラストカラーの使用
- ダークテーマ
- 派手なアニメーション
- Industrial / tech系のデザイン要素

---

## 動物データ（12枚）

| ファイル名（先頭8文字） | 日本語名 | 英語名 | カテゴリ |
|------------------------|----------|--------|---------|
| 1f68f84f | カエル | Frog | water |
| 2142cf6a | エビ | Shrimp | water |
| 22efc936 | サル | Monkey | land |
| 326df7bc | ひよこ | Chick | sky |
| 3bda9ac1 | ウシ | Cow | land |
| 4c84a5b5 | ウサギ | Rabbit | land |
| 8079708e | チョウチョ | Butterfly | sky |
| a8e1b305 | 人魚姫 | Mermaid | water |
| af8932d9 | タヌキ | Tanuki | land |
| b8c2fac2 | パンダ | Panda | land |
| e2a09e43 | コアラ | Koala | land |
| f40e1d54 | てんとうむし | Ladybug | sky |

カテゴリ内訳: 陸上(land)×6 / 海・水(water)×3 / 空・虫(sky)×3

---

## コードレビュー基準

`/review` コマンドまたは `.claude/hooks/review-check.sh` で自動検証できる。
以下が全パスすることを常に確認すること。

### HTML チェックリスト

- [ ] `Noto+Serif+JP` Google Fonts読み込みが `<head>` に存在する
- [ ] `aria-live="polite"` がカードグリッドに設定されている
- [ ] モーダルに `role="dialog"` `aria-modal="true"` がある
- [ ] モーダルに `id="modal-close"` ボタンが存在する
- [ ] モーダルに `hidden` 属性がある（初期非表示）
- [ ] `Escape` キーでモーダルを閉じる処理がある
- [ ] モーダル閉じ後にフォーカスを元の要素に戻す処理がある
- [ ] 画像に `loading="lazy"` が設定されている（動的生成含む）
- [ ] 画像パスが相対パス（`images/portfolio/`）になっている
- [ ] カードに `tabindex="0"` と `role="button"` が設定されている（JS生成）
- [ ] モーダル開閉時に `document.body.style.overflow` を制御している
- [ ] フィルターボタンに `data-filter` 属性がある（all/land/water/sky）

### CSS チェックリスト

- [ ] `--color-primary: #e8a4b8` が定義されている
- [ ] フォントスタックに `'Noto Serif JP'` が含まれる
- [ ] カードhoverが `translateY(-4px)` を使用している
- [ ] ボタンの `border-radius` が `50px`（pill）である
- [ ] 3列グリッド `repeat(3, 1fr)` が定義されている
- [ ] 2列（tablet）`repeat(2, 1fr)` が定義されている
- [ ] 1列（mobile）`grid-template-columns: 1fr` が定義されている
- [ ] `.filter-bar` スタイルが存在する
- [ ] `.filter-btn--active` スタイルが存在する
- [ ] モーダル overlay が `rgba(0, 0, 0, 0.4)` を使用している
- [ ] モーダルの `modalScaleIn` アニメーションが定義されている
- [ ] カードの `cardFadeIn` アニメーションが定義されている
- [ ] カードhover shadowが `rgba(0, 0, 0, 0.08) 0 2px 8px` に一致している（YAML sm仕様）
- [ ] アクセントshadowが `rgba(232, 164, 184` を含む
- [ ] transitionが `0.3s` または `0.25s` を使用している

---

## 変更時のルール

1. デザイントークンを変更する場合は必ずYAML設計書と照合すること
2. 新しいカードカテゴリを追加する場合は `animals` 配列と `filter-bar` を両方更新する
3. GitHub Pagesへのデプロイは `main` ブランチへのpushで自動反映される
4. 画像ファイルは `images/portfolio/` に配置し、パスは相対パスを使用する
