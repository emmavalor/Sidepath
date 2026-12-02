
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "suggestions", "latitude", "longitude"]

  static values = {
    token: String
  }

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content
  }

  disconnect() {
    clearTimeout(this.timeout)
  }

  search() {
    clearTimeout(this.timeout)

    const query = this.inputTarget.value.trim()

    if (query.length < 3) {
      this.clearSuggestions()
      return
    }

    this.timeout = setTimeout(() => {
      this.fetchSuggestions(query)
    }, 300)
  }

  async fetchSuggestions(query) {
    try {
      const url = new URL(
        `https://api.mapbox.com/geocoding/v5/mapbox.places/${encodeURIComponent(query)}.json`
      )

      url.searchParams.set("access_token", this.token)
      url.searchParams.set("autocomplete", "true")
      url.searchParams.set("country", "fr")
      url.searchParams.set("language", "fr")
      url.searchParams.set("limit", "5")
      url.searchParams.set("types", "address,poi,place,locality")
      url.searchParams.set("proximity", "2.3522,48.8566")

      const response = await fetch(url)

      if (!response.ok) throw new Error("Erreur Mapbox")

      const data = await response.json()

      this.displaySuggestions(data.features)
    } catch (error) {
      console.error("Mapbox autocomplete:", error)
    }
  }

  displaySuggestions(features) {
    this.suggestionsTarget.innerHTML = ""

    features.forEach((feature) => {
      const button = document.createElement("button")

      button.type = "button"
      button.className = "autocomplete-suggestion"
      button.textContent = feature.place_name

      button.addEventListener("click", () => {
        this.selectSuggestion(feature)
      })

      this.suggestionsTarget.appendChild(button)
    })
  }

  selectSuggestion(feature) {
    this.inputTarget.value = feature.place_name

    const [longitude, latitude] = feature.center

    this.latitudeTarget.value = latitude
    this.longitudeTarget.value = longitude

    this.clearSuggestions()
  }

  clearSuggestions() {
    this.suggestionsTarget.innerHTML = ""
  }
}
