import { Controller } from "@hotwired/stimulus"

// Acordeón de los bloques de la home.
export default class extends Controller {
  static targets = ["panel", "chevron"]

  toggle() {
    this.panelTarget.hidden = !this.panelTarget.hidden
    this.chevronTarget.style.transform = this.panelTarget.hidden ? "" : "rotate(180deg)"
  }
}
