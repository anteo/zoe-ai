import {Controller} from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["nameInput", "tab", "panel", "factsCountBadge", "form", "actions", "save"]
  static values = {currentSection: String, discardMessage: String, resetUrl: String}

  connect() {
    this.activateSection(this.currentSectionValue || this.defaultSection)
    this.updateActions()

    if (this.hasNameInputTarget && this.nameInputTarget.value.trim() === "") {
      this.nameInputTarget.focus()
    }
  }

  showSection(event) {
    event.preventDefault()
    this.activateSection(event.currentTarget.dataset.section)
  }

  updateFactsCountBadge(event) {
    if (this.hasFactsCountBadgeTarget) this.factsCountBadgeTarget.textContent = event.detail.count
    this.updateActions()
  }

  updateActions() {
    if (!this.hasActionsTarget) return

    const dirty = Array.from(this.formTarget.elements).some((control) => this.changed(control)) ||
      this.formTarget.querySelector("[data-character-facts-target='draftStore'] [data-fact-id]") !== null

    this.actionsTarget.hidden = !dirty
    this.saveTarget.disabled = !dirty || this.formTarget.getAttribute("aria-busy") === "true"
    if (dirty) this.element.dataset.unsavedChanges = this.discardMessageValue
    else delete this.element.dataset.unsavedChanges
  }

  changed(control) {
    if (control.disabled) return false
    if (control.matches("[data-instructions-target='instructionInput']")) return control.value.trim() !== ""
    if (!control.name?.startsWith("character[")) return false
    if (control instanceof HTMLTextAreaElement) return control.value !== control.defaultValue
    if (!(control instanceof HTMLInputElement)) return false

    switch (control.type) {
      case "checkbox": return control.checked !== control.defaultChecked
      case "file": return control.files.length > 0
      case "hidden": return control.name.endsWith("[_destroy]") && control.value === "1"
      default: return control.value !== control.defaultValue
    }
  }

  discardChanges() {
    const form = this.formTarget
    const frame = form.closest("turbo-frame")
    if (!frame || frame.hasAttribute("busy") || form.getAttribute("aria-busy") === "true") return

    const url = new URL(this.resetUrlValue, window.location.href)
    url.searchParams.set("section", this.currentSectionValue)
    window.Turbo.visit(url, { frame: frame.id })
  }

  activateSection(section) {
    if (!this.hasTabTarget || !this.hasPanelTarget) return

    const activeSection = section || this.defaultSection
    this.currentSectionValue = activeSection

    this.tabTargets.forEach((tab) => {
      const active = tab.dataset.section === activeSection
      tab.classList.toggle("tab-active", active)
      tab.setAttribute("aria-selected", active ? "true" : "false")
    })

    this.panelTargets.forEach((panel) => {
      const active = panel.dataset.section === activeSection
      panel.classList.toggle("hidden", !active)
    })
  }

  get defaultSection() {
    return this.tabTargets[0]?.dataset.section
  }
}
