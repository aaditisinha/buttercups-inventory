json.array!(@styles) do |style|
  json.extract! style, :id, :style_code, :name, :product_type
  json.url style_url(style, format: :json)
end
