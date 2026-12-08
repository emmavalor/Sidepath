import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="edit-path"
export default class extends Controller {
  static targets = [ "shorter", "recommended" ]
  static values = { method: String }

  connect() {
  }

  toggleActive() {
    const method_input = document.getElementById("method");

    this.methodValue == "recommended" ? this.methodValue = "shorter" : this.methodValue = "recommended";
    method_input.value = this.methodValue;

    this.shorterTarget.classList.toggle("active");
    this.recommendedTarget.classList.toggle("active");
  }
}
