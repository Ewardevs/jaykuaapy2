import { Controller } from "@hotwired/stimulus"

const VALIDATORS = {
  nombre: (value) => value.trim().length >= 2,
  email: (value) => /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value.trim()),
  telefono: (value) => value.trim() === "" || value.replace(/\D/g, "").length >= 7,
  destino: (value) => value.trim() !== "",
  mensaje: (value) => value.trim().length >= 10
}

export default class extends Controller {
  static targets = ["field", "submit"]

  // Sólo frena el envío si algo está mal; si todo valida, el form postea normal.
  submit(event) {
    const allValid = this.fieldTargets.map((field) => this.validate(field)).every(Boolean)
    if (allValid) return

    event.preventDefault()
    const firstInvalid = this.fieldTargets.find((field) => field.classList.contains("invalid"))
    if (!firstInvalid) return

    const y = firstInvalid.getBoundingClientRect().top + window.scrollY - 120
    window.scrollTo({ top: y, behavior: "smooth" })
    firstInvalid.focus({ preventScroll: true })
  }

  revalidate(event) {
    if (event.target.classList.contains("invalid")) this.validate(event.target)
  }

  validateOnBlur(event) {
    if (event.target.value.trim() !== "") this.validate(event.target)
  }

  validate(field) {
    const attribute = this.attributeOf(field)
    const validator = VALIDATORS[attribute]
    if (!validator) return true

    const valid = validator(field.value)
    field.classList.toggle("invalid", !valid)
    this.element.querySelector(`.err-msg[data-for="${field.name}"]`)?.classList.toggle("show", !valid)
    return valid
  }

  // "inquiry[email]" -> "email"
  attributeOf(field) {
    return field.name.replace(/^\w+\[/, "").replace(/\]$/, "")
  }
}
