json.array!(@sizes) do |size|
  json.extract! size, :id, :product_type, :size
  json.url size_url(size, format: :json)
end
