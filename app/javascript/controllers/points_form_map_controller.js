import AutocompleteController from "controllers/autocomplete_controller"

// Uniquement pour le formulaire des Points (new + edit).
// Hérite de l'autocomplete de Victor : search(), suggestions, remplissage lat/lng.
// Ajoute : la carte, le pin, le clic et le glisser-déposer.
export default class extends AutocompleteController {
  // Les cibles "input", "suggestions", "latitude" et "longitude" sont héritées
  static targets = ["mapPointsForm"]

  connect() {
    super.connect()   // récupère le jeton Mapbox comme avant (ca utilise ce que Vcitor a fait avec le SUper)

    this.map = new mapboxgl.Map({
      accessToken: this.token,
      container: this.mapPointsFormTarget,
      style: "mapbox://styles/mapbox/streets-v12",
      center: [2.3488, 48.8534],
      zoom: 12
    });

    this.map.on("load", () => {
      const layers = this.map.getStyle().layers;

      layers.forEach((layer) => {
        // Masque toutes les couches dont l'ID ou la source-layer contient "poi"
        if (layer.id.includes("poi") || layer["source-layer"] === "poi_label") {
          this.map.setLayoutProperty(layer.id, "visibility", "none");
        }
      });
    });

    this.map.addControl(new mapboxgl.GeolocateControl({
      positionOptions: { enableHighAccuracy: true }
    }), "top-right")

    // Clic sur la carte : écrit la position dans les champs, puis place le pin
    this.map.on("click", (event) => {
      this.updateInputs(event.lngLat)
      this.updatePin()
    })

    // Page edit : affiche le pin si le point a déjà des coordonnées
    this.updatePin()
  }

  disconnect() {
    super.disconnect()   // clearTimeout de Victor
    this.map?.remove()
  }

  // L'adresse choisie dans la liste remplit déjà lat/lng (code de Victor) :
  // on y ajoute seulement le pin
  selectSuggestion(feature) {
    super.selectSuggestion(feature)
    this.updatePin()
  }

  // inputs -> pin
  updatePin() {
    const lat = parseFloat(this.latitudeTarget.value)
    const lng = parseFloat(this.longitudeTarget.value)
    if (isNaN(lat) || isNaN(lng)) return

    if (this.marker) {
      this.marker.setLngLat([lng, lat])
    } else {
      this.marker = new mapboxgl.Marker({ color: "#614CEA", draggable: true })
        .setLngLat([lng, lat])
        .addTo(this.map)

      // glisser-déposer : met à jour les champs
      this.marker.on("dragend", () => this.updateInputs(this.marker.getLngLat()))
    }
    this.map.flyTo({ center: [lng, lat], zoom: 15 })
  }

  // pin -> inputs
  updateInputs(lngLat) {
    this.latitudeTarget.value = lngLat.lat.toFixed(6)
    this.longitudeTarget.value = lngLat.lng.toFixed(6)
  }

  // Entrée ne doit pas envoyer le formulaire
  preventSubmit(event) {
    if (event.key === "Enter") event.preventDefault()
  }
}
