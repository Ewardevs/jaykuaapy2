import { Controller } from "@hotwired/stimulus"

// Scroll suave para los anchors internos, descontando la altura de la navbar.
const NAV_OFFSET = 72

export default class extends Controller {
  scroll(event) {
    const anchor = event.target.closest('a[href^="#"]')
    if (!anchor) return

    const hash = anchor.getAttribute("href")
    if (hash.length < 2) return

    const destination = document.querySelector(hash)
    if (!destination) return

    event.preventDefault()
    const y = destination.getBoundingClientRect().top + window.scrollY - NAV_OFFSET
    window.scrollTo({ top: Math.max(0, y), behavior: "smooth" })
  }
}
