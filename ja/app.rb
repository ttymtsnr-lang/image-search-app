require "sinatra"

# このアプリは全てブラウザ内（JavaScript）で動きます。
# Sinatra は静的なページを返すだけで、画像はサーバに一切アップロードされません。
# ユーザがファイルピッカーで自分の写真アプリから画像を選ぶ → ブラウザで比較。

set :bind, "0.0.0.0"
set :port, 4567

get "/" do
  erb :index
end
