json.array!(@products) do |product|
  json.extract! product, :id, :name, :cost_price, :product_type, :style_id
  json.url product_url(product, format: :json)
end
