import { Controller } from "@hotwired/stimulus"

// Alterna el fondo de la navbar al scrollear y maneja el menú móvil.
export default class extends Controller {
  static targets = ["header", "menu", "toggle", "iconOpen", "iconClose"]

  connect() {
    this.onScroll = this.onScroll.bind(this)
    window.addEventListener("scroll", this.onScroll, { passive: true })
    this.onScroll()
  }

  disconnect() {
    window.removeEventListener("scroll", this.onScroll)
  }

  onScroll() {
    const scrolled = window.scrollY > 40
    this.element.classList.toggle("nav-scrolled", scrolled)
    this.element.classList.toggle("nav-top", !scrolled)
    this.element.classList.toggle("py-3", scrolled)
    this.element.classList.toggle("py-4", !scrolled)
  }

  toggleMenu() {
    this.setMenu(this.menuTarget.classList.contains("hidden-menu"))
  }

  closeMenu() {
    this.setMenu(false)
  }

  setMenu(open) {
    this.menuTarget.classList.toggle("hidden-menu", !open)
    this.iconOpenTarget.classList.toggle("hidden", open)
    this.iconCloseTarget.classList.toggle("hidden", !open)
    this.toggleTarget.setAttribute("aria-expanded", open ? "true" : "false")
    this.toggleTarget.setAttribute("aria-label", open ? "Cerrar menú" : "Abrir menú")
  }
}
