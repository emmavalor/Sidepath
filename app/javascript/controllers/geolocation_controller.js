
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "latitude", "longitude", "status"]

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content
  }

  getCurrentPosition() {
    if (!navigator.geolocation) {
      this.showError("Geolocation is not supported by your browser.")
      return
    }

    this.inputTarget.placeholder = "Getting your location..."

    navigator.geolocation.getCurrentPosition(
      (position) => this.handlePosition(position),
      (error) => this.handleError(error),
      {
        enableHighAccuracy: true,
        timeout: 10000,
        maximumAge: 60000
      }
    )
  }

  async handlePosition(position) {
    const latitude = position.coords.latitude
    const longitude = position.coords.longitude

    this.latitudeTarget.value = latitude
    this.longitudeTarget.value = longitude

    try {
      const url = new URL(
        `https://api.mapbox.com/geocoding/v5/mapbox.places/${longitude},${latitude}.json`
      )

      url.searchParams.set("access_token", this.token)
      url.searchParams.set("language", "en")
      url.searchParams.set("limit", "1")

      const response = await fetch(url)
      if (!response.ok) throw new Error("Mapbox API error")

      const data = await response.json()

      if (data.features.length > 0) {
        this.inputTarget.value = data.features[0].place_name
      } else {
        this.inputTarget.value = `${latitude}, ${longitude}`
      }
    } catch (error) {
      console.error(error)
      this.showError("Unable to retrieve your address.")
    }
  }

  handleError(error) {
    const messages = {
      1: "Location permission denied.",
      2: "Your location is currently unavailable.",
      3: "Location request timed out."
    }

    this.showError(messages[error.code] || "An unknown location error occurred.")
  }

  showError(message) {
    console.error(message)

    if (this.hasStatusTarget) {
      this.statusTarget.textContent = message
    }

    this.inputTarget.placeholder = "Enter a starting point"
  }
}
