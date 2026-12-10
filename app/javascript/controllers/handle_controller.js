import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="handle"
export default class extends Controller {
  static targets = ["navNext", "navFooter", "progressBar", "arrow"]
  static values = {
    length: Number
  }

  connect() {
    this.updateProgressBar();
  }

  lengthValueChanged() {
    this.updateProgressBar();
  }

  toggle() {
    this.navNextTarget.classList.toggle("hidden");
    this.navFooterTarget.classList.toggle("hidden");

    // Menu replié : flèche vers le haut. Menu déplié : flèche vers le bas.
    const collapsed = this.navNextTarget.classList.contains("hidden");
    this.arrowTarget.classList.toggle("fa-chevron-up", collapsed);
    this.arrowTarget.classList.toggle("fa-chevron-down", !collapsed);
  }

  updateProgressBar() {
    const width = 100 * this.lengthValue;
    this.progressBarTarget.style.width = `${width}%`;
  }
}
