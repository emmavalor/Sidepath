import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["map", "latitude", "longitude"]

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content;

    // Initialisation unique de la carte
    this.map = new mapboxgl.Map({
      accessToken: this.token,
      container: this.mapTarget,
      style: 'mapbox://styles/mapbox/streets-v12',
      center: [2.3488, 48.8534],
      zoom: 12
    });
    console.log(this.latitudeTarget)
    console.log(this.longitudeTarget)

  }

  updatePin() {
    // Lecture Inputs + conversion text a number - Pour mapbox:
    const lat = parseFloat(this.latitudeTarget.value)
    const lng = parseFloat(this.longitudeTarget.value)

    // If one of them is not a valid number yet (empty, or "48." being typed), stop here:
    if (isNaN(lat) || isNaN(lng)) return

    // Before pin Created -> box empty -> undefined so else branch, True -> the box holds an object already:
    if (this.marker) {
      this.marker.setLngLat([lng, lat])
    } else {
      this.marker = new mapboxgl.Marker({ color: "#614CEA" })
        .setLngLat([lng, lat])
        .addTo(this.map)
    }
    // Go to pin:
    this.map.flyTo({ center: [lng, lat], zoom: 15 })
  }
}
