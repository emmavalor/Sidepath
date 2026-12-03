import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="point-map" (points/new form)
// Part 1: type lat/long in the inputs      -> the pin appears / moves
// Part 2: click the map or drag the pin    -> the inputs are updated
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

    // Pin PART  - Click on the map: write the position in the inputs, then place the pin there
    this.map.on("click", (event) => {
      this.updateInputs(event.lngLat)
      this.updatePin()
    })

  }

  // PART 1 - inputs -> pin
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
      this.marker = new mapboxgl.Marker({ color: "#614CEA", draggable: true })
        .setLngLat([lng, lat])
        .addTo(this.map)

      // PART 2 - Pin Part - Drag the pin: when the user lets go, write its new position in the inputs
      this.marker.on("dragend", () => {
        this.updateInputs(this.marker.getLngLat())
      })
    }
    // Go to pin:
    this.map.flyTo({ center: [lng, lat], zoom: 15 })
  }

  // PART 2 - pin part - Pin -> inputs
  updateInputs(lngLat) {
    this.latitudeTarget.value = lngLat.lat.toFixed(6)
    this.longitudeTarget.value = lngLat.lng.toFixed(6)
  }
}
