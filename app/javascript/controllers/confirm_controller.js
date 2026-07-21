import { Controller } from "@hotwired/stimulus"

// Modal de confirmación para acciones destructivas.
export default class extends Controller {
  static targets = ["dialog", "text", "form"]

  open(event) {
    event.preventDefault()
    const trigger = event.currentTarget
    this.textTarget.textContent = trigger.dataset.confirmText
    this.formTarget.action = trigger.dataset.confirmUrl
    this.dialogTarget.hidden = false
  }

  close() {
    this.dialogTarget.hidden = true
  }
}
