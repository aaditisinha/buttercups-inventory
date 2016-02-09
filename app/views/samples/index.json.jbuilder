json.array!(@samples) do |sample|
  json.extract! sample, :id, :sample_code, :place, :reason, :given_on, :stock_item_id
  json.url sample_url(sample, format: :json)
end
