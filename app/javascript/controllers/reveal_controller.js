import { Controller } from "@hotwired/stimulus"

// Revela los elementos .reveal cuando entran al viewport.
// Se monta una sola vez en <body> y observa todo el documento.
export default class extends Controller {
  connect() {
    const elements = this.element.querySelectorAll(".reveal")

    if (!("IntersectionObserver" in window)) {
      elements.forEach((el) => el.classList.add("is-visible"))
      return
    }

    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return
          entry.target.classList.add("is-visible")
          this.observer.unobserve(entry.target)
        })
      },
      { threshold: 0.15, rootMargin: "0px 0px -8% 0px" }
    )

    elements.forEach((el) => this.observer.observe(el))
  }

  disconnect() {
    this.observer?.disconnect()
  }
}
