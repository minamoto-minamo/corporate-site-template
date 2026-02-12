# Corporate Site Template

Vue.js + SQL Server を使用したコーポレートサイトのテンプレートです。

## 技術スタック

- **フロントエンド**: Vue 3 + Vite + Vue Router + TypeScript
- **バックエンド**: Node.js + Express + mssql (tedious)
- **データベース**: SQL Server
- **スタイル**: カスタムCSS (フレームワーク不使用)

## ページ構成

| ページ | パス | 内容 |
|--------|------|------|
| トップ | `/` | ヒーローセクション、サービス概要、最新ニュース |
| 会社概要 | `/about` | 会社情報、沿革、アクセス |
| サービス | `/services` | サービス一覧 (DBから取得) |
| ニュース | `/news` | ニュース一覧 (ページネーション付き) |
| ニュース詳細 | `/news/:id` | ニュース記事の詳細 |
| お問い合わせ | `/contact` | フォーム送信 → DB保存 |

## セットアップ

### 1. リポジトリをクローン

```bash
git clone https://github.com/<your-username>/corporate-site-template.git
cd corporate-site-template
```

### 2. 環境変数の設定

```bash
cp .env.example .env
```

`.env` ファイルを編集し、SQL Server の接続情報を設定してください。

### 3. データベースの初期化

SQL Server Management Studio (SSMS) または `sqlcmd` で `database/init.sql` を実行してください。

```bash
sqlcmd -S localhost -U sa -P YourPassword123! -d corporate_site -i database/init.sql
```

### 4. 依存パッケージのインストール

```bash
npm run install:all
```

### 5. 開発サーバーの起動

```bash
npm run dev
```

- フロントエンド: http://localhost:3000
- バックエンドAPI: http://localhost:4000

### フロントエンドのみビルド

```bash
npm run build
```

## API エンドポイント

| メソッド | パス | 説明 |
|----------|------|------|
| GET | `/api/health` | ヘルスチェック |
| GET | `/api/news?page=1&limit=10` | ニュース一覧 |
| GET | `/api/news/:id` | ニュース詳細 |
| GET | `/api/services` | サービス一覧 |
| POST | `/api/contact` | お問い合わせ送信 |

## ディレクトリ構成

```
corporate-site-template/
├── frontend/          # Vue 3 フロントエンド
├── backend/           # Express API サーバー
├── database/          # SQL Server 初期化スクリプト
├── .env.example       # 環境変数テンプレート
└── package.json       # ルートスクリプト
```

## ライセンス

MIT
