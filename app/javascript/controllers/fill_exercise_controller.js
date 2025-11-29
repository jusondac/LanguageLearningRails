import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="fill-exercise"
export default class extends Controller {
  static targets = ["input", "sentence", "feedback", "submitBtn", "score"]

  connect() {
    this.correctAnswers = 0
    this.totalQuestions = this.sentenceTargets.length
  }

  checkInput(event) {
    const input = event.currentTarget
    const index = this.inputTargets.indexOf(input)

    // Auto-advance to next input if this one is filled
    if (input.value.trim() !== "" && index < this.inputTargets.length - 1) {
      // Find next empty input
      for (let i = index + 1; i < this.inputTargets.length; i++) {
        if (this.inputTargets[i].value.trim() === "") {
          this.inputTargets[i].focus()
          break
        }
      }
    }

    this.checkAllFilled()
  }

  checkAllFilled() {
    const allFilled = this.inputTargets.every(input => input.value.trim() !== "")

    if (allFilled && this.hasSubmitBtnTarget) {
      this.submitBtnTarget.disabled = false
      this.submitBtnTarget.classList.remove("opacity-50", "cursor-not-allowed")
    }
  }

  submit(event) {
    event.preventDefault()

    // Collect all answers grouped by sentence
    const formData = new FormData()
    formData.append("exercise_type", "fill")

    this.sentenceTargets.forEach((sentence, sentenceIndex) => {
      const sentenceId = sentence.dataset.sentenceId
      const inputs = sentence.querySelectorAll("input[data-fill-exercise-target='input']")
      const words = Array.from(inputs).map(input => input.value.trim())

      formData.append(`answers[${sentenceIndex}][id]`, sentenceId)
      words.forEach((word, wordIndex) => {
        formData.append(`answers[${sentenceIndex}][words][${wordIndex}]`, word)
      })
    })

    // Show loading state
    this.submitBtnTarget.disabled = true
    this.submitBtnTarget.textContent = "Checking..."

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
        this.displayResults(data)
      })
      .catch(error => {
        console.error("Error:", error)
        this.submitBtnTarget.disabled = false
        this.submitBtnTarget.textContent = "Submit Answers"
      })
  }

  displayResults(data) {
    // Display results inline
    data.results.forEach((result, index) => {
      const sentenceElement = this.sentenceTargets[index]
      const inputs = sentenceElement.querySelectorAll("input[data-fill-exercise-target='input']")

      if (result.correct) {
        sentenceElement.classList.add("bg-green-50", "border-green-300")
        inputs.forEach(input => {
          input.classList.add("bg-green-100", "border-green-500")
          input.disabled = true
        })
        this.correctAnswers++
      } else {
        sentenceElement.classList.add("bg-red-50", "border-red-300")
        inputs.forEach((input, inputIndex) => {
          input.classList.add("bg-red-100", "border-red-500")
          input.disabled = true

          // Show correct answer
          const correctWord = result.correct_answers[inputIndex]
          const feedbackDiv = document.createElement("div")
          feedbackDiv.className = "text-sm text-red-600 mt-1"
          feedbackDiv.textContent = `Correct: ${correctWord}`
          input.parentElement.appendChild(feedbackDiv)
        })
      }
    })

    // Update score
    if (this.hasScoreTarget) {
      this.scoreTarget.textContent = `Score: ${data.correct_count} / ${data.total}`
    }

    // Hide submit button and show retry/continue buttons
    this.submitBtnTarget.classList.add("hidden")
    this.showActionButtons(data)
  }

  showActionButtons(data) {
    const container = this.submitBtnTarget.parentElement

    const retryBtn = document.createElement("button")
    retryBtn.textContent = "Try Again"
    retryBtn.className = "px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700"
    retryBtn.onclick = () => window.location.reload()

    const continueBtn = document.createElement("button")
    continueBtn.textContent = "Continue"
    continueBtn.className = "px-6 py-3 bg-green-600 text-white rounded-lg hover:bg-green-700 ml-4"
    continueBtn.onclick = () => window.location.href = "/dashboard/index"

    container.appendChild(retryBtn)
    container.appendChild(continueBtn)
  }

  showHint(event) {
    const button = event.currentTarget
    const sentenceElement = button.closest("[data-fill-exercise-target='sentence']")
    const translation = sentenceElement.dataset.translation

    const hintDiv = document.createElement("div")
    hintDiv.className = "mt-2 p-2 bg-blue-50 border border-blue-200 rounded text-sm text-blue-800"
    hintDiv.textContent = `Translation: ${translation}`

    button.parentElement.appendChild(hintDiv)
    button.disabled = true
    button.classList.add("opacity-50")
  }
}
