-- Corporate Site Template - Database Initialization Script
-- Target: SQL Server

-- ============================================
-- テーブル作成
-- ============================================

-- 会社情報テーブル
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'company_info')
BEGIN
    CREATE TABLE company_info (
        id INT IDENTITY(1,1) PRIMARY KEY,
        key_name NVARCHAR(100) NOT NULL UNIQUE,
        value NVARCHAR(MAX) NOT NULL,
        updated_at DATETIME2 DEFAULT GETDATE()
    );
END
GO

-- サービステーブル
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'services')
BEGIN
    CREATE TABLE services (
        id INT IDENTITY(1,1) PRIMARY KEY,
        title NVARCHAR(200) NOT NULL,
        description NVARCHAR(500) NOT NULL,
        detail NVARCHAR(MAX),
        icon NVARCHAR(10) DEFAULT '💼',
        sort_order INT DEFAULT 0,
        is_active BIT DEFAULT 1,
        created_at DATETIME2 DEFAULT GETDATE(),
        updated_at DATETIME2 DEFAULT GETDATE()
    );
END
GO

-- ニューステーブル
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'news')
BEGIN
    CREATE TABLE news (
        id INT IDENTITY(1,1) PRIMARY KEY,
        title NVARCHAR(300) NOT NULL,
        summary NVARCHAR(500),
        content NVARCHAR(MAX) NOT NULL,
        category NVARCHAR(50) NOT NULL DEFAULT N'お知らせ',
        is_published BIT DEFAULT 0,
        published_at DATETIME2,
        created_at DATETIME2 DEFAULT GETDATE(),
        updated_at DATETIME2 DEFAULT GETDATE()
    );

    CREATE INDEX idx_news_published ON news (is_published, published_at DESC);
END
GO

-- お問い合わせテーブル
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'contacts')
BEGIN
    CREATE TABLE contacts (
        id INT IDENTITY(1,1) PRIMARY KEY,
        name NVARCHAR(100) NOT NULL,
        email NVARCHAR(255) NOT NULL,
        phone NVARCHAR(20),
        subject NVARCHAR(200) NOT NULL,
        message NVARCHAR(MAX) NOT NULL,
        is_read BIT DEFAULT 0,
        created_at DATETIME2 DEFAULT GETDATE()
    );
END
GO

-- ============================================
-- 初期データ投入
-- ============================================

-- 会社情報
INSERT INTO company_info (key_name, value) VALUES
    (N'company_name', N'株式会社コーポレートサイト'),
    (N'established', N'2020年4月1日'),
    (N'capital', N'1,000万円'),
    (N'ceo', N'代表 太郎'),
    (N'employees', N'50名'),
    (N'address', N'〒100-0001 東京都千代田区千代田1-1-1'),
    (N'tel', N'03-1234-5678'),
    (N'email', N'info@example.com');
GO

-- サービス
INSERT INTO services (title, description, detail, icon, sort_order) VALUES
    (N'ITコンサルティング',
     N'最適なIT戦略の立案から実行までをサポートします。',
     N'お客様のビジネス課題を深く理解し、最新のテクノロジーを活用した最適なIT戦略をご提案します。DX推進、クラウド移行、セキュリティ対策など、幅広い分野でお客様のデジタル変革を支援します。',
     N'💡', 1),
    (N'システム開発',
     N'業務に最適なシステムをオーダーメイドで開発します。',
     N'Webアプリケーション、業務システム、モバイルアプリなど、お客様の要件に合わせたシステムを設計・開発・運用いたします。アジャイル開発手法を採用し、迅速かつ柔軟な開発を実現します。',
     N'⚙️', 2),
    (N'クラウドサービス',
     N'クラウド環境の構築・移行・運用を一括支援します。',
     N'AWS、Azure、GCPなど主要クラウドプラットフォームに対応。既存システムのクラウド移行から、クラウドネイティブなアプリケーション開発まで、包括的なクラウドサービスを提供します。',
     N'☁️', 3),
    (N'データ分析・AI',
     N'データドリブンな意思決定を支援するAIソリューションを提供します。',
     N'ビッグデータの収集・分析基盤の構築から、機械学習モデルの開発、BIダッシュボードの構築まで。お客様のデータ活用を総合的にサポートし、ビジネスインサイトの獲得を加速します。',
     N'📊', 4);
GO

-- ニュース
INSERT INTO news (title, summary, content, category, is_published, published_at) VALUES
    (N'ウェブサイトをリニューアルしました',
     N'コーポレートサイトを全面リニューアルしました。新しいデザインでより見やすくなりました。',
     N'<p>このたび、弊社コーポレートサイトを全面リニューアルいたしました。</p><p>新しいデザインでは、お客様に必要な情報をより簡単に見つけていただけるよう、ナビゲーションとレイアウトを刷新しました。</p><p>今後も、お客様にとって使いやすいウェブサイトを目指し、改善を続けてまいります。</p>',
     N'お知らせ', 1, '2024-04-01'),
    (N'新サービス「データ分析・AI」を開始しました',
     N'ビッグデータ分析とAIを活用した新しいソリューションサービスの提供を開始しました。',
     N'<p>弊社は、データ分析・AIソリューションサービスの提供を開始いたしました。</p><h2>サービス概要</h2><p>ビッグデータの収集・分析基盤の構築から、機械学習モデルの開発、BIダッシュボードの構築まで、お客様のデータ活用を総合的にサポートいたします。</p><p>詳細は<a href="/services">サービスページ</a>をご覧ください。</p>',
     N'サービス', 1, '2024-03-15'),
    (N'年末年始休業のお知らせ',
     N'年末年始の休業期間についてご案内いたします。',
     N'<p>誠に勝手ながら、下記の期間を年末年始休業とさせていただきます。</p><p><strong>休業期間: 2024年12月28日（土）〜 2025年1月5日（日）</strong></p><p>休業期間中のお問い合わせは、1月6日（月）以降に順次ご対応させていただきます。</p><p>ご不便をおかけしますが、何卒ご了承くださいますようお願い申し上げます。</p>',
     N'お知らせ', 1, '2024-12-20');
GO
