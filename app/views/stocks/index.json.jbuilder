json.array!(@stocks) do |stock|
  json.extract! stock, :id, :product_id, :size_id, :color_id, :quantity_received, :quantity_total, :quantity_inward, :quantity_outward, :quantity_return, :quantity_exchange
  json.url stock_url(stock, format: :json)
end
