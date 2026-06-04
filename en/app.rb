require "sinatra"

# Everything runs inside the browser (JavaScript).
# Sinatra just serves a single static page — no image ever leaves the device.
# The user picks photos from their device's Photos app via the file picker.

set :bind, "0.0.0.0"
set :port, 4568

get "/" do
  erb :index
end
