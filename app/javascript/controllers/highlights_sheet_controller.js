import { Controller } from "@hotwired/stimulus"

// Feuille de navigation : "main" (résumé), "list" (highlights along the way)
// ou "detail" (un highlight). Un seul est visible à la fois, l'URL ne change pas.
export default class extends Controller {
  static targets = ["main", "list", "detail"]

  connect() {
    this.current = this.mainTarget
    this.previous = this.mainTarget
  }

  showMain() {
    this.show(this.mainTarget)
  }

  showList() {
    this.show(this.listTarget)
  }

  showDetail(event) {
    const id = String(event.params.id)
    const detail = this.detailTargets.find((el) => el.dataset.pointId === id)
    if (!detail) return

    // On retient d'où l'on vient (la feuille principale ou la liste)
    this.previous = this.current
    this.show(detail)
  }

  // "Go back" : retour à la dernière vue visitée
  goBack() {
    this.show(this.previous || this.listTarget)
  }

  show(visible) {
    [this.mainTarget, this.listTarget, ...this.detailTargets].forEach((element) => {
      element.hidden = element !== visible
    })
    this.current = visible
    this.element.classList.toggle("nav-sheet--expanded", visible !== this.mainTarget)
    this.element.scrollTop = 0
  }
}
