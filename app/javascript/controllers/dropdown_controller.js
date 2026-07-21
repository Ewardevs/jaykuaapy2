import { Controller } from "@hotwired/stimulus"

// Menú desplegable que se cierra al hacer click fuera o con Escape.
export default class extends Controller {
  static targets = ["menu"]

  connect() {
    this.onDocumentClick = this.onDocumentClick.bind(this)
    this.onKeydown = this.onKeydown.bind(this)
    document.addEventListener("click", this.onDocumentClick)
    document.addEventListener("keydown", this.onKeydown)
  }

  disconnect() {
    document.removeEventListener("click", this.onDocumentClick)
    document.removeEventListener("keydown", this.onKeydown)
  }

  toggle(event) {
    event.stopPropagation()
    this.menuTarget.hidden = !this.menuTarget.hidden
  }

  onDocumentClick(event) {
    if (!this.element.contains(event.target)) this.menuTarget.hidden = true
  }

  onKeydown(event) {
    if (event.key === "Escape") this.menuTarget.hidden = true
  }
}
