import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="handle"
export default class extends Controller {
  static targets = ["navProgress", "progressBar"]
  static values = {
    length: String
  }

  connect() {
    this.updateProgressBar();
  }

  toggle() {
    this.navProgressTarget.classList.toggle("hidden");
  }

  updateProgressBar() {
    const width = 100 / this.lengthValue;
    this.progressBarTarget.style.width = `${width}%`;
  }
}
