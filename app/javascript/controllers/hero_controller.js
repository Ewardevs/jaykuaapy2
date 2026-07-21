import { Controller } from "@hotwired/stimulus"

// Dispara la animación de entrada del hero.
export default class extends Controller {
  connect() {
    requestAnimationFrame(() => {
      this.element.querySelectorAll(".hero-anim").forEach((el) => el.classList.add("play"))
    })
  }
}
