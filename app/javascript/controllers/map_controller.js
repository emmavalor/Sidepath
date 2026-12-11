import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["startAddress", "endAddress", "pathData", "initialRoute", "waypointsRoute"]
  static values = { highlights: Array,
                    highlightPoints: Array                  }

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content;

    this.allCoordinates = []; // Pour ajuster le zoom sur l'ensemble des 2 trajets

    const start_address = this.startAddressTarget.dataset.address;
    const end_address = this.endAddressTarget.dataset.address;

    // ⚠️ RENSEIGNE TES POINTS INTERMÉDIAIRES ICI (adresses ou "long,lat")
    const waypoints = this.highlightsValue;

    this.initItineraries(start_address, end_address, waypoints);
  }

  // Convertit une adresse en chaîne "long,lat" (ou la retourne telle quelle si déjà au format "long,lat")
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
    // 1. Géocodage des points communs et des étapes intermédiaires
    const start_coordinates = await this.coordinates(start);
    const end_coordinates = await this.coordinates(end);

    const start_coord_array = start_coordinates.split(',').map(Number);
    const end_coord_array = end_coordinates.split(',').map(Number);
    const waypoints_coord_arrays = waypoints;

    // 2. Initialisation unique de la carte
    this.map = new mapboxgl.Map({
      accessToken: this.token,
      container: 'map',
      style: 'mapbox://styles/mapbox/streets-v12',
      center: start_coord_array,
      zoom: 14,
      config: {
        basemap: {
          showPointOfInterestLabels: false
        }
      }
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

    // Remove the GPS in the Your path Page
    // this.map.addControl(new mapboxgl.GeolocateControl({
    //   positionOptions: { enableHighAccuracy: true },
    //   trackUserLocation: true,
    //   showUserHeading: true
    // }), "top-right");

    this.map.on('load', async () => {
      // Marqueurs communs Départ et Arrivée
      this.addMainMarkers(start_coord_array, end_coord_array);

      // Marqueurs pour les étapes intermédiaires du second itinéraire
      // waypoints_coord_arrays.forEach((coord) => {
      //   new mapboxgl.Marker({ color: '#614CEA', scale: 0.75 })
      //     .setLngLat(coord)
      //     .addTo(this.map);
      // });

      // Pins des highlights : icône de la catégorie + popup au clic (J'ai recopier ce que Emma avait fait)
      this.highlightPointsValue.forEach((point) => {
        const marker = document.createElement("div");
        marker.className = "point-map-marker point-map-marker--highlight";

        const pin = document.createElement("div");
        pin.className = "point-map-marker__pin";

        const icon = document.createElement("i");
        icon.classList.add("fa-solid", point.icon || "fa-location-dot");

        pin.appendChild(icon);
        marker.appendChild(pin);

                // 1 phrase en description:
        // const firstSentence = (point.description || "").split(/(?<=[.!?])\s+/)[0];

        new mapboxgl.Marker({
          element: marker,
          anchor: "bottom"
        })
          .setLngLat([point.longitude, point.latitude])
          .setPopup(
            new mapboxgl.Popup({ offset: 50, maxWidth: "360px", className: "path-popup" })
              .setHTML(
                `<article class="highlight-on-map">
                  ${point.image_url ? `<img src="${point.image_url}" alt="" onerror="this.remove()">` : ""}
                  <div>
                    <h4>${point.name}</h4>
                    <span class="tag tag--small"><i class="fa-solid ${point.icon || "fa-location-dot"}"></i>${point.category}</span>
                  </div>
                </article>`
              )
          )
          .addTo(this.map);
      });



      // ITINÉRAIRE 1 : Direct (Départ -> Arrivée)
      const directPath = `${start_coordinates};${end_coordinates}`;
      await this.getRoute(directPath, 'route-direct', '#b8b8b8');

      // ITINÉRAIRE : Départ -> Étapes -> Arrivée
      const detourPoints = [
        start_coordinates,
        ...waypoints_coord_arrays.map(coord => coord.join(',')),
        end_coordinates
      ];

      const detourPath = detourPoints.join(';');

      await this.getRoute(detourPath, 'route-waypoints', '#491BC9');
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

    if (!this.initial_route) {
      this.initial_route = data;
    }

    this.addDurationRouteMarker(data, routeId);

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
          'line-opacity': 1,
          'line-dasharray': routeId === 'route-direct' ? [2, 2] : [1, 0]
        }
      });
    }

    // Cumul des coordonnées pour englober les deux itinéraires dans le zoom
    this.allCoordinates.push(...data.geometry.coordinates);

    const bounds = this.allCoordinates.reduce(
      (bounds, coord) => bounds.extend(coord),
      new mapboxgl.LngLatBounds(this.allCoordinates[0], this.allCoordinates[0])
    );

    this.map.fitBounds(bounds, {
      padding: 50
    });

     // Get initial route duration and distance
    const initial_duration = Math.round(this.initial_route.duration / 60);
    const initial_distance = (this.initial_route.distance / 1000).toFixed(1);

    // Get route with waypoints duration and distance
    const duration = Math.round(data.duration / 60);
    const distance = (data.distance / 1000).toFixed(1);

    // Display initial route informations
    this.initialRouteTarget.textContent = `${initial_duration} min`
    this.waypointsRouteTarget.textContent = `${duration} min`

    // Display route with waypoints informations
    this.pathDataTarget.innerHTML = `<div class="path-data">
                                      <i class="fa-solid fa-route"></i>
                                      <p>${distance} km </p>
                                    </div>`;
  }

  // Map Instructions
  displayInstructions(steps) {
    this.steps = steps;
    this.currentStep = 0;

    this.showInstruction();
  }

  showInstruction() {
    const step = this.steps[this.currentStep];

    const instruction = document.getElementById('current-instruction');
    const counter = document.getElementById('step-counter');

    instruction.innerHTML = `
      <h3>${step.maneuver.instruction}</h3>
      <p>${Math.round(step.distance)} mètres</p>
      <p>${Math.round(step.duration / 60)} min</p>
    `;

    counter.textContent = `${this.currentStep + 1} / ${this.steps.length}`;

    document.getElementById('previous-step').disabled = this.currentStep === 0;

    document.getElementById('next-step').disabled =
      this.currentStep === this.steps.length - 1;
  }

  nextStep() {
    if (this.currentStep < this.steps.length - 1) {
      this.currentStep++;
      this.showInstruction();
    }
  }

  previousStep() {
    if (this.currentStep > 0) {
      this.currentStep--;
      this.showInstruction();
    }
  }

  // Add Markers
  addSecretMarkers(secrets) {
    secrets.forEach((secret) => {
      const markerElement = document.createElement("div");

      markerElement.className = "secret-map-marker";
      markerElement.innerHTML = '<i class="fa-regular fa-gem"></i>';

      new mapboxgl.Marker({
        element: markerElement,
        anchor: "center"
      })
        .setLngLat([secret.longitude, secret.latitude])
        .addTo(this.map);
    });
  }

  addHighlightMarkers(highlights) {
    const categoryIcons = {
      "Architecture": "fa-building",
      "History": "fa-book-open",
      "Memory": "fa-monument",
      "Industry": "fa-industry",
      "Legend": "fa-dragon",
      "Literature": "fa-book",
      "Art": "fa-palette",
      "Cinema": "fa-film",
      "Music": "fa-music",
      "Personality": "fa-user",
      "Passage & Courtyard": "fa-door-open",
      "Nature": "fa-leaf",
      "Sport": "fa-futbol",
      "Science": "fa-flask",
      "Religion": "fa-place-of-worship",
      "Politics": "fa-landmark",
      "Food": "fa-utensils",
      "Fun Fact": "fa-lightbulb",
      "Transport": "fa-train",
      "Viewpoint": "fa-binoculars",
      "Street Art": "fa-spray-can"
    };

    highlights.forEach((highlight) => {
      const markerElement = document.createElement("div");

      markerElement.className = "highlight-map-marker";

      const category = highlight.category?.toLowerCase();
      const iconClass = categoryIcons[highlight.category] || "fa-location-dot";

      markerElement.innerHTML = `<i class="fa-solid ${iconClass}"></i>`;

      new mapboxgl.Marker({
        element: markerElement,
        anchor: "center"
      })
        .setLngLat([highlight.longitude, highlight.latitude])
        .addTo(this.map);
    });
  }

  addMainMarkers(start, end) {
    // Marqueur Départ (Vert)
    new mapboxgl.Marker({ color: '#10B981' })
      .setLngLat(start)
      .addTo(this.map);

    // Marqueur Arrivée (Rouge)
    new mapboxgl.Marker({ color: '#EF4444' })
      .setLngLat(end)
      .addTo(this.map);
  }

  addDurationRouteMarker(route, routeId) {
    const coordinates = route.geometry.coordinates;

    // Récupère le point situé au milieu du tracé
    const middleIndex = Math.floor(coordinates.length / 2);
    const middleCoordinate = coordinates[middleIndex];

    if (routeId === "route-direct") {
      this.initialRouteMarker = new mapboxgl.Marker({
        element: this.initialRouteTarget,
        anchor: "center"
      })
        .setLngLat(middleCoordinate)
        .addTo(this.map);
    } else {
      this.waypointsRouteMarker = new mapboxgl.Marker({
        element: this.waypointsRouteTarget,
        anchor: "center"
      })
        .setLngLat(middleCoordinate)
        .addTo(this.map);
    }

  }
}
