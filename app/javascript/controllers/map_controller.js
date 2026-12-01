import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="map"
export default class extends Controller {
  connect() {
    this.token = document.querySelector(
      'meta[name="mapbox-token"]'
    )?.content

    const start_address = document.getElementById('start-address');
    const end_address = document.getElementById('end-address');
    this.coordinates(start_address);
    this.coordinates(end_address);

    map_url = `https://api.mapbox.com/directions/v5/mapbox/walking/${this.coordinates()}&access_token=${this.token}`
  }

  async coordinates(address) {
    const address = address;

    const url = `https://api.mapbox.com/search/geocode/v6/forward?q=${encodeURIComponent(address)}&country=FR&access_token=${MAPBOX_TOKEN}`;

    const response = await fetch(url);
    const data = await response.json();

    const coordinates = data.features[0].geometry.coordinates;

    long = coordinates[0];
    lat = coordinates[1];

    return long, lat;
  }
}
