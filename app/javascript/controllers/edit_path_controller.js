import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="edit-path"
export default class extends Controller {
  static targets = [ "shorter", "recommended" ]
  static values = { method: String }

  connect() {
    if (this.methodValue === "shorter") {
      this.shorterTarget.classList.add("active");
      this.recommendedTarget.classList.remove("active");
    } else {
      this.shorterTarget.classList.remove("active");
      this.recommendedTarget.classList.add("active");
    }
  }
}
