# Ruby Sinatra marketplace app (build variant 3)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-marketplace-123"

ITEMS = []

get "/marketplaces" do
  ITEMS.join("\n")
end

post "/marketplaces" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
