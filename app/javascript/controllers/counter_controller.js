import { Controller } from "@hotwired/stimulus"

// Anima un número de 0 al valor objetivo la primera vez que se ve.
export default class extends Controller {
  static targets = ["value"]
  static values = { target: Number, suffix: { type: String, default: "" }, duration: { type: Number, default: 1700 } }

  connect() {
    if (!("IntersectionObserver" in window)) return this.run()

    this.observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (!entry.isIntersecting) return
          this.run()
          this.observer.disconnect()
        })
      },
      { threshold: 0.4 }
    )
    this.observer.observe(this.element)
  }

  disconnect() {
    this.observer?.disconnect()
  }

  run() {
    const start = performance.now()
    const step = (now) => {
      const progress = Math.min((now - start) / this.durationValue, 1)
      const eased = 1 - Math.pow(1 - progress, 3)
      const value = Math.round(this.targetValue * eased)
      this.valueTarget.textContent = value.toLocaleString("es") + this.suffixValue
      if (progress < 1) requestAnimationFrame(step)
    }
    requestAnimationFrame(step)
  }
}
