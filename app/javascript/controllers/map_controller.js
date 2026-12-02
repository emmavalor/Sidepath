import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="map"
export default class extends Controller {
  static targets = ["startAddress", "endAddress", "pathData"]

  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content

    let start_address = this.startAddressTarget;
    let end_address = this.endAddressTarget;
    start_address = start_address.dataset.address;
    end_address = end_address.dataset.address;

    this.itinerary(start_address, end_address);
  }

  async coordinates(ad) {
    const address = ad;

    const url = `https://api.mapbox.com/search/geocode/v6/forward?q=${encodeURIComponent(address)}&country=FR&access_token=${this.token}`;

    const response = await fetch(url);
    const data = await response.json();

    const coordinates = data.features[0].geometry.coordinates;

    const long = coordinates[0];
    const lat = coordinates[1];

    const coord = `${long},${lat}`;

    return coord
  }

  async itinerary(start, end) {
    const start_coordinates = await this.coordinates(start);
    const end_coordinates = await this.coordinates(end);

    const params = new URLSearchParams({
      access_token: this.token,
      geometries: "geojson",
      overview: "full"
    });

    const map_url = `https://api.mapbox.com/directions/v5/mapbox/walking/${start_coordinates};${end_coordinates}?${params}`;

    const response = await fetch(map_url);

    if (!response.ok) {
      throw new Error(`Mapbox error: ${response.status}`);
    }
    const data = await response.json();

    const start_coord = data.routes[0].geometry.coordinates[0];
    const end_coord = data.routes[0].geometry.coordinates[data.routes[0].geometry.coordinates.length - 1];

    this.displayMap(start_coord, end_coord);
  }

  displayMap(start_coord, end_coord) {
    const accessToken = this.token;
    this.map = new mapboxgl.Map({
      accessToken,
      container: 'map', // container id
      style: 'mapbox://styles/mapbox/streets-v12', // map style
      center: start_coord, // starting position
      zoom: 12 // starting zoom
    });

    this.map.on('load', () => {
      // this.getRoute(start_coord, end_coord);
      this.addMarkers(start_coord, end_coord);
    });
  }

  // create a function to make a directions request and update the destination
  async getRoute(start, end) {
    // make a directions request using cycling profile
    const query = await fetch(`https://api.mapbox.com/directions/v5/mapbox/walking/${start[0]},${start[1]};${end[0]},${end[1]}?steps=true&geometries=geojson&access_token=${this.token}`);
    const json = await query.json();
    const data = json.routes[0];
    const geojson = {
      'type': 'Feature',
      'properties': {},
      'geometry': data.geometry
    };

    if (this.map.getSource('route')) {
      // if the route already exists on the map, reset it using setData
      this.map.getSource('route').setData(geojson);
    }

    // otherwise, add a new layer using this data
    else {
      this.map.addLayer({
        id: 'route',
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
          'line-color': '#614CEA',
          'line-width': 5,
          'line-opacity': 0.75
        }
      });
    }
    const coordinates = data.geometry.coordinates;

    const bounds = coordinates.reduce(
      (bounds, coord) => bounds.extend(coord),
      new mapboxgl.LngLatBounds(coordinates[0], coordinates[0])
    );

    this.map.fitBounds(bounds, {
      padding: 50
    });

    const instructions = document.getElementById('instructions');
    const steps = data.legs[0].steps;

    this.displayInstructions(steps);
  }

  addMarkers(start, end) {
    // add origin marker to the map
    new mapboxgl.Marker({ color: '#614CEA' })
      .setLngLat(start)
      .addTo(this.map);

    // add destination marker to the map
    new mapboxgl.Marker({ color: '#614CEA' })
      .setLngLat(end)
      .addTo(this.map);

    // make an initial directions request on load
    this.getRoute(start, end);
  }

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
}
