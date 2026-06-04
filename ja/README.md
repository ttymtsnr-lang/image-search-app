# 画像マッチ検索 (Ruby / Sinatra 版)

Python (Flask + PIL) 版を Ruby (Sinatra + MiniMagick) に書き直したもの。

## 構成

```
image_search_ruby/
├── Gemfile
├── app.rb              # Flask の app.py に相当
├── views/
│   ├── layout.erb      # 共通レイアウト
│   ├── index.erb       # トップページ (= templates/index.html)
│   └── result.erb      # 結果ページ (= templates/result.html)
└── public/
    ├── style.css       # CSS
    ├── images/         # 基準画像（ここに比較対象を置く）
    └── uploads/        # ユーザがアップした画像
```

## 準備

ImageMagick が必要です。

```bash
brew install imagemagick
```

依存 gem のインストール：

```bash
cd /Users/toshi/le_wagon/image_search_ruby
bundle install
```

## 起動

```bash
bundle exec ruby app.rb
```

ブラウザで `http://localhost:4567` を開く。

## Python 版との対応

| Python (Flask + PIL)       | Ruby (Sinatra + MiniMagick) |
| -------------------------- | --------------------------- |
| `@app.route("/")`          | `get "/"` / `post "/"`      |
| `render_template("x.html")`| `erb :x`                    |
| `Image.open(...)`          | `MiniMagick::Image.open(..)`|
| `img.resize((100, 100))`   | `c.resize "100x100!"`       |
| `img.getpixel((x, y))`     | `img.get_pixels[y][x]`      |
| `request.files["image"]`   | `params[:image]`            |
| `os.path.join(...)`        | `File.join(...)`            |
| `os.listdir(...)`          | `Dir.entries(...)`          |
