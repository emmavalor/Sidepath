import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="edit-path"
export default class extends Controller {
  static targets = ["shorter", "recommended"]

  connect() {
  }

  toggleActive(e) {
    // const method = this.shorterTarget.children[0].innerText
    console.log(e);
    this.shorterTarget.classList.toggle("active");
    this.recommendedTarget.classList.toggle("active");
  }
}
