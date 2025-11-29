import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="spell-exercise"
export default class extends Controller {
  static targets = ["input", "hint", "feedback", "submitBtn", "progress"]

  connect() {
    this.currentQuestion = 0
    this.answers = []
    this.totalQuestions = this.inputTargets.length
    this.updateProgress()
  }

  checkSpelling(event) {
    const input = event.currentTarget
    const index = this.inputTargets.indexOf(input)
    const feedbackElement = this.feedbackTargets[index]

    if (input.value.trim() === "") {
      feedbackElement.textContent = ""
      return
    }

    // Provide live feedback (optional - can be disabled for harder difficulty)
    const hint = this.hintTargets[index].dataset.word
    const userInput = input.value.trim().toLowerCase()
    const correctWord = hint.toLowerCase()

    if (userInput === correctWord) {
      feedbackElement.textContent = "✓ Correct!"
      feedbackElement.className = "text-green-600 text-sm mt-1"
      input.classList.remove("border-red-300")
      input.classList.add("border-green-500")
    } else if (correctWord.startsWith(userInput)) {
      feedbackElement.textContent = "Keep going..."
      feedbackElement.className = "text-blue-600 text-sm mt-1"
      input.classList.remove("border-green-500", "border-red-300")
    } else {
      feedbackElement.textContent = "Check your spelling"
      feedbackElement.className = "text-red-600 text-sm mt-1"
      input.classList.remove("border-green-500")
      input.classList.add("border-red-300")
    }
  }

  nextQuestion() {
    // Store current answer
    const currentInput = this.inputTargets[this.currentQuestion]
    this.answers[this.currentQuestion] = currentInput.value.trim()

    // Move to next question
    if (this.currentQuestion < this.totalQuestions - 1) {
      this.currentQuestion++
      this.updateProgress()
      this.scrollToQuestion()
    } else {
      this.enableSubmit()
    }
  }

  previousQuestion() {
    if (this.currentQuestion > 0) {
      this.currentQuestion--
      this.updateProgress()
      this.scrollToQuestion()
    }
  }

  scrollToQuestion() {
    const questionElement = this.inputTargets[this.currentQuestion].closest(".question-card")
    if (questionElement) {
      questionElement.scrollIntoView({ behavior: "smooth", block: "center" })
    }
  }

  updateProgress() {
    if (this.hasProgressTarget) {
      const percentage = ((this.currentQuestion + 1) / this.totalQuestions) * 100
      this.progressTarget.style.width = `${percentage}%`
      this.progressTarget.textContent = `${this.currentQuestion + 1} / ${this.totalQuestions}`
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

    // Collect all answers
    const formData = new FormData()
    formData.append("exercise_type", "spell")

    this.inputTargets.forEach((input, index) => {
      const questionId = input.dataset.questionId
      const answer = input.value.trim()
      formData.append(`answers[${index}][id]`, questionId)
      formData.append(`answers[${index}][answer]`, answer)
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
        this.showResults(data)
      })
      .catch(error => {
        console.error("Error:", error)
        this.submitBtnTarget.disabled = false
        this.submitBtnTarget.textContent = "Submit Answers"
      })
  }

  showResults(data) {
    // Show results inline or redirect
    window.location.href = `/exercises/results?type=spell&correct=${data.correct_count}&total=${data.total}`
  }

  showHint(event) {
    const button = event.currentTarget
    const hintText = button.dataset.hint
    const hintElement = button.nextElementSibling

    hintElement.textContent = `Hint: ${hintText}`
    hintElement.classList.remove("hidden")
    button.disabled = true
  }
}
