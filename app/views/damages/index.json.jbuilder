json.array!(@damages) do |damage|
  json.extract! damage, :id, :damage_code, :reason, :given_on, :order_id, :stock_item_id
  json.url damage_url(damage, format: :json)
end
