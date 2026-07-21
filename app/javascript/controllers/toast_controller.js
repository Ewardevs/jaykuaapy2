import { Controller } from "@hotwired/stimulus"

// El toast del admin se retira solo pasados unos segundos.
export default class extends Controller {
  static values = { duration: { type: Number, default: 2600 } }

  connect() {
    this.timer = setTimeout(() => this.element.remove(), this.durationValue)
  }

  disconnect() {
    clearTimeout(this.timer)
  }
}
