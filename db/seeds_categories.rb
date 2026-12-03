categories = [
  "Architecture",
  "History",
  "Memory",
  "Industry",
  "Legend",
  "Literature",
  "Art",
  "Cinema",
  "Music",
  "Personality",
  "Passage & Courtyard",
  "Nature",
  "Sport",
  "Science",
  "Religion",
  "Politics",
  "Food",
  "Fun Fact",
  "Transport",
  "Viewpoint",
  "Street Art"
]

categories.each do |name|
  Category.find_or_create_by!(name: name)
end
