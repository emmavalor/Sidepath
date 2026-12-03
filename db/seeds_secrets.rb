
SECRETS = [
  {
    name: "Les Dalles de la Guillotine",
    rating: 3.6,
    admin_recommendation: true,
    description: <<~DESC.strip,
      Au croisement de la rue de la Roquette et de la rue Croix-Faubin, juste en face de l'entrée du square de la Roquette, baissez les yeux vers la chaussée pour observer un vestige historique discret et saisissant : les cinq dalles de pierre de la guillotine.

      Ces dalles rappellent les exécutions publiques qui se déroulaient à cet endroit devant l'ancienne prison de la Grande Roquette.
      Un témoignage insolite et glaçant du vieux Paris judiciaire, à observer librement en pleine rue.
    DESC
    address: "166 Rue de la Roquette, 75011 Paris",
    latitude: 48.8576,
    longitude: 2.3849,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Dalles%20guillotine%20Roquette%20Paris.jpg",
    categories: ["Urban History", "Traces of the Past", "Historical Anecdote", "Unusual"]
  }
]

SECRETS.each do |poi|
  secret = Point.find_or_initialize_by(
    name: poi[:name],
    kind: "secret"
  )

  secret.assign_attributes(
    description: poi[:description],
    address: poi[:address],
    latitude: poi[:latitude],
    longitude: poi[:longitude],
    image_url: poi[:image_url],
    rating: poi[:rating],
    admin_recommendation: poi[:admin_recommendation]
  )

  secret.save!

  poi[:categories].each do |category_name|
    category = Category.find_by!(name: category_name)
    secret.categories << category unless secret.categories.include?(category)
  end
end
