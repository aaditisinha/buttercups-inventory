json.array!(@returns) do |return|
  json.extract! return, :id, :order_code, :comments
  json.url return_url(return, format: :json)
end
