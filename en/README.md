# Image Match Search (Ruby / Sinatra, English edition)

An English version of the Ruby/Sinatra port of the original Flask + PIL app.

## Layout

```
image_search_ruby_en/
├── Gemfile
├── app.rb              # equivalent of Flask's app.py
├── views/
│   ├── layout.erb      # shared layout
│   ├── index.erb       # home page (= templates/index.html)
│   └── result.erb      # result page (= templates/result.html)
└── public/
    ├── style.css       # CSS
    ├── images/         # reference images (drop comparison targets here)
    └── uploads/        # where uploaded images are saved
```

## Setup

Requires ImageMagick.

```bash
brew install imagemagick
```

Install Ruby gems:

```bash
cd /Users/toshi/le_wagon/image_search_ruby_en
bundle install
```

## Run

```bash
bundle exec ruby app.rb
```

Open http://localhost:4568 in your browser.

(The Japanese version runs on port 4567, so the two can run side by side.)

## Python → Ruby mapping

| Python (Flask + PIL)        | Ruby (Sinatra + MiniMagick)   |
| --------------------------- | ----------------------------- |
| `@app.route("/")`           | `get "/"` / `post "/"`        |
| `render_template("x.html")` | `erb :x`                      |
| `Image.open(...)`           | `MiniMagick::Image.open(...)` |
| `img.resize((100, 100))`    | `c.resize "100x100!"`         |
| `img.getpixel((x, y))`      | `img.get_pixels[y][x]`        |
| `request.files["image"]`    | `params[:image]`              |
| `os.path.join(...)`         | `File.join(...)`              |
| `os.listdir(...)`           | `Dir.entries(...)`            |
