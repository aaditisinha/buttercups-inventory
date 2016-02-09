json.array!(@giveaways) do |giveaway|
  json.extract! giveaway, :id, :giveaway_code, :name, :given_on
  json.url giveaway_url(giveaway, format: :json)
end
