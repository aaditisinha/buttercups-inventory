json.array!(@exchanges) do |exchange|
  json.extract! exchange, :id, :order_code, :comments, :exchange_id
  json.url exchange_url(exchange, format: :json)
end
