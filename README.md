# image-search-app

Pick a face photo, then pick a bunch of photos from your device — the app tells you which one has the most similar face. Everything runs **inside the browser**, so no image ever leaves your machine.

Originally a Python + Flask + PIL exercise, ported to Ruby + Sinatra, and rewritten to use the [face-api.js](https://github.com/vladmandic/face-api) 128-dim face embedding instead of naive pixel diff.

## Two language editions

| Edition | Path | Port | Language |
| --- | --- | --- | --- |
| 日本語版 | [`ja/`](ja) | 4567 | Japanese |
| English | [`en/`](en) | 4568 | English |

Both editions are identical apart from UI text and port number, so they can be run side by side.

## How it works

1. The Sinatra server serves a single HTML page.
2. The browser loads face-api.js + its models (~7 MB, cached after first load).
3. The user picks a query image and a set of "library" photos via the OS file picker.
   On iOS / Android this opens the Photo Library directly.
4. For each photo, face-api.js detects a face and produces a 128-dimensional
   embedding.
5. The Euclidean distance between the query embedding and each library
   embedding gives the similarity — the closest one wins.

A distance below **0.6** is the conventional threshold for "same person".

## Setup

```bash
# install Ruby gems
cd ja        # or: cd en
bundle install
bundle exec ruby app.rb
```

Open <http://localhost:4567> (Japanese) or <http://localhost:4568> (English).

> The pure-pixel-diff version used [MiniMagick](https://github.com/minimagick/minimagick),
> which required `brew install imagemagick`. The current face-recognition version
> runs entirely in the browser and **no longer needs ImageMagick**.

## Project layout

```
image-search-app/
├── ja/                          # Japanese edition
│   ├── Gemfile
│   ├── app.rb                   # Sinatra — just serves the page
│   ├── views/
│   │   ├── layout.erb
│   │   └── index.erb            # all the JS lives here
│   └── public/style.css
├── en/                          # English edition (mirror of ja/)
│   ├── Gemfile
│   ├── app.rb
│   ├── views/
│   │   ├── layout.erb
│   │   └── index.erb
│   └── public/style.css
└── README.md
```

## Privacy

The app makes a **one-time** network request to a public CDN
(<https://cdn.jsdelivr.net>) to download face-api.js and its model weights.
After that, **no image, no embedding, and no metadata is ever uploaded**.
Everything stays in the tab.

## Credits

- [face-api.js](https://github.com/justadudewhohacks/face-api.js) and its
  actively maintained fork [@vladmandic/face-api](https://github.com/vladmandic/face-api)
- Sinatra, Puma
