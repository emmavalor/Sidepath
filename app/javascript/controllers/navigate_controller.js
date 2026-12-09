import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="navigate"
export default class extends Controller {
  static targets = ["map", "pathData", "arrivalTime", "instructions", "next", "confirm", "stopGPS"]
  static values = { highlights: Array,
                    secrets: Array,
                    markerImage: String,
                    highlightObject: Array
                  }

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content;

    // Step by step instructions initialisation
    this.steps = [];
    this.currentStepIndex = 0;
    this.watchId = null;
    this.maneuverRadius = 30; // meter distance before next instruction
    this.nextTurnDistance = null;

    // Saved Highlights for current path
    this.pointsNotSeen = this.pointsValue

    this.allCoordinates = [];

    const start_address = this.mapTarget.dataset.start;
    const end_address = this.mapTarget.dataset.end;

    // Les points sont au format [longitude, latitude]
    const waypoints = this.pointsValue;

    this.initItineraries(start_address, end_address, waypoints);
  }

  // Convertit une adresse en coordonnées "long,lat"
  async coordinates(ad) {
    const isCoord = /^-?\d+(\.\d+)?,-?\d+(\.\d+)?$/.test(ad.trim());
    if (isCoord) return ad.trim();

    const url = `https://api.mapbox.com/search/geocode/v6/forward?q=${encodeURIComponent(ad)}&country=FR&access_token=${this.token}`;
    const response = await fetch(url);
    const data = await response.json();

    const [long, lat] = data.features[0].geometry.coordinates;
    return `${long},${lat}`;
  }

  async initItineraries(start, end, waypoints = []) {
    // 1. Géocodage du départ et de l'arrivée uniquement
    const start_coordinates = await this.coordinates(start);
    const end_coordinates = await this.coordinates(end);

    const start_coord_array = start_coordinates.split(',').map(Number);
    const end_coord_array = end_coordinates.split(',').map(Number);

    const waypoints_coord_arrays = waypoints;

    // 2. Initialisation unique de la carte
    this.map = new mapboxgl.Map({
      accessToken: this.token,
      container: 'navigate_map',
      style: 'mapbox://styles/mapbox/streets-v12',
      center: start_coord_array,
      zoom: 12,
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

    this.map.on('load', async () => {
      // Marqueurs communs Départ et Arrivée
      this.addMainMarkers(start_coord_array, end_coord_array);

      // Marqueurs pour les étapes intermédiaires
      waypoints_coord_arrays.forEach((coord) => {
        new mapboxgl.Marker({ color: '#614CEA', scale: 0.75 })
          .setLngLat(coord)
          .addTo(this.map);
      });

      this.secretsValue.forEach(secret => {
        const marker = document.createElement("div");
        marker.className = "point-map-marker";

        const pin = document.createElement("div");
        pin.className = "point-map-marker__pin";

        const icon = document.createElement("i");
        icon.classList.add("fa-solid");

        marker.classList.add("point-map-marker--secret");
        icon.classList.add("fa-gem");

        pin.appendChild(icon);
        marker.appendChild(pin);

        new mapboxgl.Marker({
          element: marker,
          anchor: "center"
        })
          .setLngLat([secret.longitude, secret.latitude])
          .setPopup(
          new mapboxgl.Popup({ offset: 25 })
            .setHTML(
              `<div class="gem-card mb-5">
                <div class="gem-header">
                  <i class="fa-regular fa-gem"></i>
                  <h4>${secret.name}</h4>
                </div>
                <p>${secret.description}</p>
                <img src="${secret.image_url}" alt="">
              </div>`
            )
          )
          .addTo(this.map);
      });

      // ITINÉRAIRE : Départ -> Étapes -> Arrivée
      const detourPoints = [
        start_coordinates,
        ...waypoints_coord_arrays.map(coord => coord.join(',')),
        end_coordinates
      ];

      const detourPath = detourPoints.join(';');

      await this.getRoute(detourPath, 'route-waypoints', '#614CEA');
    });
  }

  async getRoute(coordinatesString, routeId, color) {
    const params = new URLSearchParams({
      steps: "true",
      geometries: "geojson",
      overview: "full",
      access_token: this.token
    });

    const query = await fetch(
      `https://api.mapbox.com/directions/v5/mapbox/walking/${coordinatesString}?${params}`
    );

    if (!query.ok) {
      throw new Error(`Mapbox error: ${query.status}`);
    }

    const json = await query.json();
    const data = json.routes[0];

    const geojson = {
      type: 'Feature',
      properties: {},
      geometry: data.geometry
    };

    if (this.map.getSource(routeId)) {
      this.map.getSource(routeId).setData(geojson);
    } else {
      this.map.addLayer({
        id: routeId,
        type: 'line',
        source: {
          type: 'geojson',
          data: geojson
        },
        layout: {
          'line-join': 'round',
          'line-cap': 'round'
        },
        paint: {
          'line-color': color,
          'line-width': 5,
          'line-opacity': 0.75
        }
      });
    }

    // Cumul des coordonnées pour ajuster le zoom
    this.allCoordinates.push(...data.geometry.coordinates);

    const bounds = this.allCoordinates.reduce(
      (bounds, coord) => bounds.extend(coord),
      new mapboxgl.LngLatBounds(this.allCoordinates[0], this.allCoordinates[0])
    );

    this.map.fitBounds(bounds, {
      padding: 50
    });

    // Get route duration, distance and arrival time
    const duration = Math.round(data.duration / 60);
    const distance = (data.distance / 1000).toFixed(1);
    const arrivalDate = new Date(Date.now() + data.duration * 1000);

    // Format arrival time
    const arrivalTime = arrivalDate.toLocaleTimeString('fr-FR', {
      hour: '2-digit',
      minute: '2-digit'
    });

    // Display route information
    this.pathDataTarget.textContent = `${this.convertDuration(duration)} - ${distance} km`;
    this.arrivalTimeTarget.textContent = `Arrive at ${arrivalTime}`;

    // Instructions
    const steps = data.legs.flatMap(leg => leg.steps);

    this.steps = steps;
    this.currentStepIndex = 0;

    this.displayInstructions(this.steps);

    this.startGPS();
  }

  addUserMarker(coordinates) {
    if (!this.userMarker) {
      const element = document.createElement("div");

      const img = document.createElement("img");
      img.src = this.markerImageValue;
      img.alt = "Ma position";
      img.style.width = "60px";
      img.style.height = "60px";
      img.style.objectFit = "contain";

      element.appendChild(img);

      this.userMarker = new mapboxgl.Marker({
        element: element,
        anchor: "center",
        rotationAlignment: "map",
        pitchAlignment: "map"
      })
        .setLngLat(coordinates)
        .addTo(this.map);
    } else {
      this.userMarker.setLngLat(coordinates);
    }
  }

  addMainMarkers(start, end) {
    // Marqueur Départ
    new mapboxgl.Marker({ color: '#C5BFFF' })
      .setLngLat(start)
      .addTo(this.map);

    // Marqueur Arrivée
    new mapboxgl.Marker({ color: '#491BC9' })
      .setLngLat(end)
      .addTo(this.map);
  }

  getManeuverIcon(maneuver) {
    const { type, modifier } = maneuver;

    if (type === "depart") return "fa-location-dot";
    if (type === "arrive") return "fa-flag-checkered";

    if (type === "uturn") return "fa-rotate-left";

    if (type === "roundabout" || type === "rotary") {
      return "fa-rotate";
    }

    if (type === "merge") return "fa-code-merge";
    if (type === "fork") return "fa-code-fork";
    if (type === "on ramp") return "fa-right-to-bracket";
    if (type === "off ramp") return "fa-right-from-bracket";

    switch (modifier) {
      case "left":
        return "fa-arrow-left";

      case "right":
        return "fa-arrow-right";

      case "slight left":
        return "fa-arrow-turn-up";

      case "slight right":
        return "fa-arrow-turn-up";

      case "sharp left":
        return "fa-arrow-left";

      case "sharp right":
        return "fa-arrow-right";

      case "straight":
        return "fa-arrow-up";

      default:
        return "fa-arrow-up";
    }
  }

  displayInstructions() {
    const currentStep = this.steps[this.currentStepIndex];
    const nextStep = this.steps[this.currentStepIndex + 1];

    if (!currentStep) return;

    const icon = this.getManeuverIcon(currentStep.maneuver);

    this.instructionsTarget.innerHTML = `<div class="instruction-step active">
                                          <div class="instruction-icon">
                                            <i class="fa-solid ${icon}"></i>
                                          </div>

                                          <div class="instruction-content">
                                            <p class="instructions-distance">${this.nextTurnDistance ?? "--"} m</p>
                                            <p class="instruction-step">${currentStep.maneuver.instruction}</p>
                                          </div>
                                        </div>

      ${nextStep ? `<div class="next-instruction">
                      <i class="fa-solid ${this.getManeuverIcon(nextStep.maneuver)}"></i>
                      <span>Next : ${nextStep.maneuver.instruction}</span>
                    </div>` : ""}`;
  }

  startGPS() {
    if (!("geolocation" in navigator)) return;

    this.watchId = navigator.geolocation.watchPosition(
      (position) => {
        const { latitude, longitude, accuracy, heading } = position.coords;

        if (accuracy > 50) return;

        const coordinates = [longitude, latitude];

        // Déplacer le marqueur GPS
        this.addUserMarker(coordinates);

        // Mettre à jour la vue de navigation
        this.updateMapView(coordinates, heading);

        // Vérifier la prochaine instruction
        this.checkNextInstruction(coordinates);
      },

      (error) => console.error("Erreur GPS :", error.message),

      {
        enableHighAccuracy: true,
        maximumAge: 1000,
        timeout: 10000
      }
    );
  }

  stopGPS(event) {
  this.confirmTarget.classList.add("hidden");
  this.stopGPSTarget.classList.remove("hidden");
  if (!event) return; // arrivée à destination : on reste sur "Quit navigation"

  const reset = (e) => {
    if (this.stopGPSTarget.contains(e.target)) return;
    this.confirmTarget.classList.remove("hidden");
    this.stopGPSTarget.classList.add("hidden");
    document.removeEventListener("pointerdown", reset, true);
  };
  document.addEventListener("pointerdown", reset, true);
}

  getDistance(coord1, coord2) {
    const toRad = (value) => value * Math.PI / 180;

    const [lon1, lat1] = coord1;
    const [lon2, lat2] = coord2;

    // rayon moyen de la Terre en metres
    const R = 6371000;

    // convertit le résultat en radians
    const dLat = toRad(lat2 - lat1);
    const dLon = toRad(lon2 - lon1);

    // Formule de Haversine. Permet de calculer la distance entre deux points GPS en tenant compte de la courbure de la Terre
    const a =
      Math.sin(dLat / 2) ** 2 +
      Math.cos(toRad(lat1)) *
      Math.cos(toRad(lat2)) *
      Math.sin(dLon / 2) ** 2;

    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));

    // Next Highlight distance from user current position
    navigator.geolocation.getCurrentPosition((position) => {
      const currentLocation = [position.coords.longitude, position.coords.latitude];

      const distance = this.convertDistance(Math.round(this.getDistance(currentLocation, this.pointsNotSeen[0])))
      this.nextTarget.textContent = distance;
    });

    return R * c;
  }

  checkNextInstruction(userCoordinates) {
    const nextIndex = this.currentStepIndex + 1;

    // Il n'y a plus d'instruction suivante
    if (nextIndex >= this.steps.length) return;

    const nextStep = this.steps[nextIndex];

    // Coordonnées du prochain changement de direction
    const nextCoordinates = nextStep.maneuver.location;

    const distance = this.getDistance(
      userCoordinates,
      nextCoordinates
    );

    this.nextTurnDistance = Math.round(distance);

    this.displayInstructions();

    // L'utilisateur est arrivé à proximité du prochain virage
    if (distance <= this.maneuverRadius) {
      this.currentStepIndex = nextIndex;

      this.updateActiveInstruction();

      // Si l'utilisateur est arrivé à destination, on arrête le GPS
      if (nextStep.maneuver.type === "arrive") {
        this.stopGPS();
      }
    }
  }

  updateActiveInstruction() {
    this.displayInstructions();
  }

  recenter() {
    if (!this.userMarker) return;
    this.map.easeTo({ center: this.userMarker.getLngLat(), zoom: 17, duration: 800 });
  }

  updateMapView(coordinates, heading) {
    this.map.easeTo({
      center: coordinates,
      zoom: 17,
      pitch: 55,
      bearing: heading ?? this.map.getBearing(),
      duration: 1000
    });
  }

  convertDuration(min) {
    const hour = Math.floor(min / 60)
    let minutes = min

    if (Math.floor(min / 60) >= 1) {
      minutes = (min - ( hour * 60));
      return `${hour}h${minutes}`
    } else {
      return `${minutes}min`
    }
  }

  convertDistance(dist) {
    if (dist > 1000) {
      const km = dist / 1000;
      return `${km.toFixed(2)}km`
    }
    return `${dist.toFixed(2)}m`
  }
}
