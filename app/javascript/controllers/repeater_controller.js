import { Controller } from "@hotwired/stimulus"

// Listas dinámicas del formulario de viaje (fechas, itinerario, incluye…).
// Clona un <template> y renumera los índices de los campos.
export default class extends Controller {
  static targets = ["list", "template", "item"]

  add() {
    const html = this.templateTarget.innerHTML.replaceAll("NEW_INDEX", this.itemTargets.length)
    this.listTarget.insertAdjacentHTML("beforeend", html)
    this.renumber()
  }

  remove(event) {
    event.target.closest("[data-repeater-target='item']").remove()
    this.renumber()
  }

  // El itinerario muestra "Día N", que debe seguir el orden visual tras borrar.
  renumber() {
    this.itemTargets.forEach((item, index) => {
      const label = item.querySelector("[data-day-label]")
      if (label) label.textContent = `Día ${index + 1}`
      const dayInput = item.querySelector("[data-day-input]")
      if (dayInput) dayInput.value = index + 1
    })
  }
}
