import { Controller } from "@hotwired/stimulus"

// Pestañas del formulario de viaje: muestran un panel sin recargar.
export default class extends Controller {
  static targets = ["tab", "panel"]
  static classes = ["active", "inactive"]

  show(event) {
    const id = event.params.panel
    this.panelTargets.forEach((panel) => {
      panel.hidden = panel.dataset.panelId !== id
    })
    this.tabTargets.forEach((tab) => {
      const on = tab.dataset.tabId === id
      tab.classList.toggle("text-[var(--brand-forest)]", on)
      tab.classList.toggle("text-mute", !on)
      const underline = tab.querySelector("[data-underline]")
      if (underline) underline.hidden = !on
    })
  }
}
