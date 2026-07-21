import { Controller } from "@hotwired/stimulus"

// Colapsa la barra lateral del admin a solo iconos.
export default class extends Controller {
  static targets = ["aside", "label", "chevron"]

  toggle() {
    const collapsed = this.asideTarget.classList.toggle("w-[76px]")
    this.asideTarget.classList.toggle("w-[248px]", !collapsed)
    this.labelTargets.forEach((el) => el.classList.toggle("hidden", collapsed))
    this.chevronTarget.style.transform = collapsed ? "rotate(180deg)" : ""
  }
}
