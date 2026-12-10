import { Controller } from "@hotwired/stimulus"
import * as turf from "@turf/turf"

// Connects to data-controller="navigate"
export default class extends Controller {
  static targets = ["map", "pathData", "arrivalTime", "instructions", "next", "confirm", "stopGPS",
                    "nextCard", "nextImage", "nextName", "nextIcon", "counter", "progressBar"]
  static values = { highlightsCoord: Array,
                    highlightsObject: Array,
                    secretsObject: Array,
                    markerImage: String
                  }

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content;

    // "See more" dans un popup : ouvre la vue détail du highlight (comme depuis la liste)
    this.mapTarget.addEventListener("click", (event) => {
      const link = event.target.closest("[data-see-more]");
      if (!link) return;
      event.preventDefault();
      document
        .querySelector(`.highlights-sheet_list [data-highlights-sheet-id-param="${link.dataset.seeMore}"]`)
        ?.click();
      document.querySelector(".path-popup .mapboxgl-popup-close-button")?.click();
    });

    // Step by step instructions initialisation
    this.steps = [];
    this.currentStepIndex = 0;
    this.watchId = null;
    this.maneuverRadius = 30; // meter distance before next instruction
    this.nextTurnDistance = null;

    // Saved Highlights for current path
    this.pointsNotSeen = this.highlightsCoordValue

    // 2 lignes ajoutée pour Turf
    this.routeLine = null
    this.checkpoints = []

    this.allCoordinates = [];

    const start_address = this.mapTarget.dataset.start;
    const end_address = this.mapTarget.dataset.end;

    // Les points sont au format [longitude, latitude]
    // const waypoints = this.pointsValue;
    const waypoints = this.highlightsCoordValue;

    // Initialisation de l'écoute de la boussole du téléphone.
    this.deviceHeading = null;
    this.setupCompass();

    this.initItineraries(start_address, end_address, waypoints);
  }


  // STEP 1 -> Create itinerary called in connect()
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

            // Pins des highlights : icône de la catégorie + popup au clic
      this.highlightsObjectValue.forEach((point) => {
        const marker = document.createElement("div");
        marker.className = "point-map-marker point-map-marker--highlight";

        const pin = document.createElement("div");
        pin.className = "point-map-marker__pin";

        const icon = document.createElement("i");
        icon.classList.add("fa-solid", point.icon || "fa-location-dot");

        pin.appendChild(icon);
        marker.appendChild(pin);

        // const firstSentence = (point.description || "").split(/(?<=[.!?])\s+/)[0];

        new mapboxgl.Marker({
          element: marker,
          anchor: "bottom"
        })
          .setLngLat([point.longitude, point.latitude])
          .setPopup(
            new mapboxgl.Popup({ offset: 50, maxWidth: "360px", className: "path-popup" })
              .setHTML(
                 `<article class="highlight-small">
                  ${point.image_url ? `<img src="${point.image_url}" alt="" onerror="this.remove()">` : ""}
                  <div>
                    <h4>${point.name}</h4>
                    <a href="#" class="see-more" data-see-more="${point.id}">See more</a>
                  </div>
                </article>`
              )
          )
          .addTo(this.map);
      });

      this.secretsObjectValue.forEach(secret => {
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
        new mapboxgl.Popup({ offset: 50, maxWidth: "360px", className: "path-popup" })
          .setHTML(
            `<article class="highlight-small highlight-small--secret">
              ${secret.image_url ? `<img src="${secret.image_url}" alt="" onerror="this.remove()">` : ""}
              <div>
                <h4>
                  <i class="fa-solid fa-gem"></i>
                  ${secret.name}
                </h4>
                <p>${(secret.description || "").split(/(?<=[.!?])\s+/)[0]}</p>
              </div>
            </article>`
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

  // STEP 1.2 -> Create start and end marker, called from initItineraries()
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

  // STEP 2 -> Convert address into "long,lat" called in initItineraries(start, end, waypoints = [])
  async coordinates(ad) {
    const isCoord = /^-?\d+(\.\d+)?,-?\d+(\.\d+)?$/.test(ad.trim());
    if (isCoord) return ad.trim();

    const url = `https://api.mapbox.com/search/geocode/v6/forward?q=${encodeURIComponent(ad)}&country=FR&access_token=${this.token}`;
    const response = await fetch(url);
    const data = await response.json();

    const [long, lat] = data.features[0].geometry.coordinates;
    return `${long},${lat}`;
  }

  // STEP 3 -> Create route with MapBox, called from initItineraries()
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

    // Vue de départ : zoom directement sur le point de départ de l'itinéraire
    this.map.jumpTo({ center: data.geometry.coordinates[0], zoom: 17 });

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

    // Bloc ajouté pour Turf :
    this.routeLine = turf.lineString(data.geometry.coordinates);
    this.checkpoints = this.highlightsObjectValue.map((point) => {
      const snapped = turf.nearestPointOnLine(
        this.routeLine,
        turf.point([point.longitude, point.latitude]),
        { units: "meters" }
      );
      return {
        ...point,
        targetDistanceAlongRoute: snapped.properties.location,
        passed: false
      };
    });

    this.startGPS();
  }

  // STEP 4 -> Display Instructions into HTML, called from getRoute() then checkNextInstruction() (step 8)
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

  // STEP 4.2 -> Create nav arrow instruction, called from displayInstructions()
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

  // STEP 5 -> Starting navigate, called from getRoute()
  startGPS() {
    if (!("geolocation" in navigator)) return;

    this.watchId = navigator.geolocation.watchPosition(
      (position) => {
        const { latitude, longitude, accuracy, heading } = position.coords;

        if (accuracy > 50) return;

        const coordinates = [longitude, latitude];
        const currentHeading = this.deviceHeading ?? heading;

        // Déplacer le marqueur GPS
        // On utilise heading en secours si la boussole n'a rien renvoyé
        this.addUserMarker(coordinates, currentHeading);

        // Vérifier la prochaine instruction
        this.checkNextInstruction(coordinates);

        // Ajouté pour Turf : Vérifier si un highlight a été dépassé
        this.checkHighlightsPassed(coordinates);
      },

      (error) => console.error("Erreur GPS :", error.message),

      {
        enableHighAccuracy: true,
        maximumAge: 1000,
        timeout: 10000
      }
    );
  }

  // STEP 6 -> Adding user current position marker, called from startGPS()
  addUserMarker(coordinates, heading = null) {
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

    if (heading !== null && !Number.isNaN(heading)) {
      this.userMarker.setRotation(heading);
    }
  }

  // STEP 7 -> Set zoom on user current position, called from startGPS()
  updateMapView(coordinates, heading) {
    this.map.easeTo({
      center: coordinates,
      zoom: 17,
      pitch: 55,
      bearing: heading ?? this.map.getBearing(),
      duration: 1000
    });
  }

  // STEP 8 -> Stock next instruction, called from startGPS()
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

  // Ajouté pour Turf :
  // STEP 8.2 -> Check if user passed any highlight along the route
  checkHighlightsPassed(userCoordinates) {
    if (!this.routeLine || !this.checkpoints.length) return;

    const snappedUser = turf.nearestPointOnLine(
      this.routeLine,
      turf.point(userCoordinates),
      { units: "meters" }
    );

    const userDistanceAlongRoute = snappedUser.properties.location;
    const distanceOffRoute = snappedUser.properties.dist;

    // Si l'utilisateur s'est trop écarté de l'itinéraire (> 30m à pied), on ignore
    if (distanceOffRoute > 30) return;

    this.checkpoints.forEach((checkpoint) => {
      if (checkpoint.passed) return;

      // 1. Distance à vol d'oiseau entre vous et le point réel
      const directDistance = this.getDistance(userCoordinates, [
        checkpoint.longitude,
        checkpoint.latitude
      ]);

      // 2. Marge de 5m après le point sur le tracé
      const passMargin = 8;

      // Validation uniquement si vous êtes proche du point ET 8m après sur la route
      if (
        directDistance <= 20 &&
        userDistanceAlongRoute >= checkpoint.targetDistanceAlongRoute + passMargin
      ) {
        checkpoint.passed = true;

        this.pointsNotSeen = this.checkpoints
          .filter((cp) => !cp.passed)
          .map((cp) => [cp.longitude, cp.latitude]);

        this.onHighlightPassed(checkpoint);
      }
    });

    // Mettre à jour la distance affichée vers le prochain highlight non vu
    if (this.pointsNotSeen.length > 0 && this.hasNextTarget) {
      const distToNext = this.getDistance(userCoordinates, this.pointsNotSeen[0]);
      this.nextTarget.textContent = this.convertDistance(Math.round(distToNext));
    } else if (this.hasNextTarget) {
      this.nextTarget.textContent = "0m";
    }
  } // <--- FIN DE checkHighlightsPassed

  onHighlightPassed(highlight) {
    console.log("Highlight dépassé :", highlight.name, highlight);

    // 1. Récupérer l'index du highlight qui vient d'être validé
    const currentIndex = this.checkpoints.findIndex((cp) => cp.id === highlight.id);

    // 2. Récupère le prochain point APRÈS celui-ci (ignore les points précédents sautés)
    const nextHighlight = this.checkpoints.find(
      (cp, index) => index > currentIndex && !cp.passed
    );

    // 3. Pour incrémenter le "X of X highlights dans le footer"
    const total = this.checkpoints.length;
    const passedCount = this.checkpoints.filter((cp) => cp.passed).length;

    // Si on est au point 1 dépassé sur 5 -> affiche "2 of 5 highlights"
    // Si tous les points sont dépassés (5 sur 5) -> reste plafonné à "5 of 5 highlights"
    if (this.hasCounterTarget) {
      const currentNumber = Math.min(passedCount, total);
      this.counterTarget.textContent = `${currentNumber} of ${total} highlights`;
    }

    // 4. Mise à jour de data-handle-length-value sur .nav-sheet
    if (this.hasProgressBarTarget) {
      this.progressBarTarget.dataset.handleLengthValue = total > 0 ? passedCount / total : 0;
    }

    // 5. Mise à jour de la card Highlight dans le footer.
    if (nextHighlight) {
      // Met à jour l'unique card HTML avec les données du nouveau point
      this.nextImageTarget.src = nextHighlight.image_url;
      this.nextImageTarget.alt = nextHighlight.name;
      this.nextNameTarget.textContent = nextHighlight.name;
      this.nextIconTarget.dataset.highlightsSheetIdParam = nextHighlight.id;
    } else {
      // Tous les highlights ont été vus : on cache l'unique card
      this.nextCardTarget.classList.add("hidden");
    }
  } //  // <--- FIN DE onHighlightPassed


  // STEP 9 -> Display new instruction, called from checkNextInstruction()
  updateActiveInstruction() {
    this.displayInstructions();
  }

  // STEP 10 -> Redirect to path_path(@path)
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

  // Intermediary step, called from checkNextInstruction()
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
    // Commenté à la demande de Turf :

    // navigator.geolocation.getCurrentPosition((position) => {
    //   const currentLocation = [position.coords.longitude, position.coords.latitude];

    //   const distance = this.convertDistance(Math.round(this.getDistance(currentLocation, this.pointsNotSeen[0])))
    //   this.nextTarget.textContent = distance;
    // });

    return R * c;
  }

  // Called on recenter icon click
  recenter() {
    if (!this.userMarker) return;
    this.map.easeTo({ center: this.userMarker.getLngLat(), zoom: 17, duration: 800 });
  }

  // Intermediary step, called from getRoute()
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

  // Intermediary step, called from getDistance()
  convertDistance(dist) {
    if (dist > 1000) {
      const km = dist / 1000;
      return `${km.toFixed(2)}km`
    }
    return `${Math.round(dist)}m`
  }

  // Méthode pour orienter le pointer dans le sens du téléphone.
  setupCompass() {
    const handleOrientation = (event) => {
      // iOS Safari fournit webkitCompassHeading (0 = Nord)
      if (event.webkitCompassHeading !== undefined) {
        this.deviceHeading = event.webkitCompassHeading;
      } else if (event.alpha !== null) {
        // Android / navigateurs standards
        this.deviceHeading = 360 - event.alpha;
      }

      if (this.userMarker && this.deviceHeading !== null) {
        this.userMarker.setRotation(this.deviceHeading);
      }
    };

    // Sur iOS 13+, l'accès à la boussole demande une permission utilisateur au clic
    if (typeof DeviceOrientationEvent !== "undefined" && typeof DeviceOrientationEvent.requestPermission === "function") {
      // Déclenché au premier toucher sur la carte
      this.mapTarget.addEventListener("click", () => {
        DeviceOrientationEvent.requestPermission()
          .then((state) => {
            if (state === "granted") {
              window.addEventListener("deviceorientation", handleOrientation, true);
            }
          })
          .catch(console.error);
      }, { once: true });
    } else {
      window.addEventListener("deviceorientationabsolute", handleOrientation, true);
      window.addEventListener("deviceorientation", handleOrientation, true);
    }
  }
}
