import { Controller } from "@hotwired/stimulus"

// Feuille de navigation : "main" (résumé), "list" (highlights along the way)
// ou "detail" (un highlight). Un seul est visible à la fois, l'URL ne change pas.
export default class extends Controller {
  static targets = ["main", "list", "detail"]

  showMain() {
    this.show(this.mainTarget)
  }

  showList() {
    this.show(this.listTarget)
  }

  showDetail(event) {
    const id = String(event.params.id)
    const detail = this.detailTargets.find((el) => el.dataset.pointId === id)
    if (detail) this.show(detail)
  }

  show(visible) {
    [this.mainTarget, this.listTarget, ...this.detailTargets].forEach((element) => {
      element.hidden = element !== visible
    })
    this.element.classList.toggle("nav-sheet--expanded", visible !== this.mainTarget)
    this.element.scrollTop = 0
  }
}
