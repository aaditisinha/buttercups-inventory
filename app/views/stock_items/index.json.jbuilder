json.array!(@stock_items) do |stock_item|
  json.extract! stock_item, :id, :barcode, :old_serial, :stock_id, :inward, :outward, :order_id, :return_id, :exchange_id
  json.url stock_item_url(stock_item, format: :json)
end
