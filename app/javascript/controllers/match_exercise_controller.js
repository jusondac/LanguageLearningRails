import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="match-exercise"
export default class extends Controller {
  static targets = ["word", "translation", "selected", "score", "submitBtn"]

  connect() {
    this.selectedWord = null
    this.selectedTranslation = null
    this.matches = []
    this.correctMatches = 0
  }

  selectWord(event) {
    const wordElement = event.currentTarget

    // Deselect previous word
    if (this.selectedWord) {
      this.selectedWord.classList.remove("ring-4", "ring-blue-500")
    }

    // Select new word
    this.selectedWord = wordElement
    this.selectedWord.classList.add("ring-4", "ring-blue-500")

    // Try to match if translation is already selected
    if (this.selectedTranslation) {
      this.tryMatch()
    }
  }

  selectTranslation(event) {
    const translationElement = event.currentTarget

    // Deselect previous translation
    if (this.selectedTranslation) {
      this.selectedTranslation.classList.remove("ring-4", "ring-blue-500")
    }

    // Select new translation
    this.selectedTranslation = translationElement
    this.selectedTranslation.classList.add("ring-4", "ring-blue-500")

    // Try to match if word is already selected
    if (this.selectedWord) {
      this.tryMatch()
    }
  }

  tryMatch() {
    const wordId = this.selectedWord.dataset.id
    const translationId = this.selectedTranslation.dataset.id

    // Store the match
    this.matches.push({
      word_id: wordId,
      translation_id: translationId
    })

    // Visual feedback
    if (wordId === translationId) {
      this.selectedWord.classList.add("bg-green-500", "text-white", "opacity-50")
      this.selectedTranslation.classList.add("bg-green-500", "text-white", "opacity-50")
      this.selectedWord.classList.add("pointer-events-none")
      this.selectedTranslation.classList.add("pointer-events-none")
      this.correctMatches++
    } else {
      this.selectedWord.classList.add("bg-red-500", "text-white")
      this.selectedTranslation.classList.add("bg-red-500", "text-white")

      // Reset after a delay
      setTimeout(() => {
        this.selectedWord.classList.remove("bg-red-500", "text-white")
        this.selectedTranslation.classList.remove("bg-red-500", "text-white")
      }, 500)
    }

    // Remove selection rings
    this.selectedWord.classList.remove("ring-4", "ring-blue-500")
    this.selectedTranslation.classList.remove("ring-4", "ring-blue-500")

    // Reset selections
    this.selectedWord = null
    this.selectedTranslation = null

    // Update score
    this.updateScore()

    // Check if all matched
    if (this.matches.length === this.wordTargets.length) {
      this.enableSubmit()
    }
  }

  updateScore() {
    if (this.hasScoreTarget) {
      this.scoreTarget.textContent = `${this.correctMatches} / ${this.wordTargets.length}`
    }
  }

  enableSubmit() {
    if (this.hasSubmitBtnTarget) {
      this.submitBtnTarget.disabled = false
      this.submitBtnTarget.classList.remove("opacity-50", "cursor-not-allowed")
    }
  }

  submit(event) {
    event.preventDefault()

    // Prepare form data
    const formData = new FormData()
    formData.append("exercise_type", "match")
    this.matches.forEach((match, index) => {
      formData.append(`pairs[${index}][word_id]`, match.word_id)
      formData.append(`pairs[${index}][translation_id]`, match.translation_id)
    })

    // Submit to server
    fetch(event.target.action, {
      method: "POST",
      body: formData,
      headers: {
        "X-CSRF-Token": document.querySelector("[name='csrf-token']").content
      }
    })
      .then(response => response.json())
      .then(data => {
        this.showResults(data)
      })
  }

  showResults(data) {
    // Redirect to results page or show modal
    window.location.href = `/exercises/results?type=match&correct=${data.correct_count}&total=${data.total}`
  }
}
