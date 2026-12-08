categories = {
  "Architecture" => "fa-building",
  "History" => "fa-landmark",
  "Memory" => "fa-brain",
  "Industry" => "fa-industry",
  "Legend" => "fa-dragon",
  "Literature" => "fa-book",
  "Art" => "fa-palette",
  "Cinema" => "fa-film",
  "Music" => "fa-music",
  "Personality" => "fa-user",
  "Passage & Courtyard" => "fa-door-open",
  "Nature" => "fa-leaf",
  "Sport" => "fa-futbol",
  "Science" => "fa-flask",
  "Religion" => "fa-place-of-worship",
  "Politics" => "fa-landmark",
  "Food" => "fa-utensils",
  "Fun Fact" => "fa-lightbulb",
  "Transport" => "fa-train",
  "Viewpoint" => "fa-binoculars",
  "Street Art" => "fa-spray-can"
}

categories.each do |name, icon|
  category = Category.find_or_create_by!(name: name)
  category.update!(icon: icon)
end
