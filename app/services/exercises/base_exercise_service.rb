# frozen_string_literal: true

module Exercises
  # Base class for all exercise services (Open/Closed Principle)
  # Defines the interface that all exercises must implement
  class BaseExerciseService
    attr_reader :user, :language, :category, :level

    def initialize(user:, language:, category: nil, level: nil)
      @user = user
      @language = language
      @category = category
      @level = level
    end

    # Template method pattern - subclasses must implement
    def generate
      raise NotImplementedError, "#{self.class} must implement #generate"
    end

    # Check answer - subclasses must implement
    def check_answer(_exercise_id, _answer)
      raise NotImplementedError, "#{self.class} must implement #check_answer"
    end

    protected

    # Shared method for recording progress
    def record_progress(vocabulary, correct)
      progress = UserProgress.find_or_initialize_by(
        user: user,
        vocabulary: vocabulary
      )
      progress.record_attempt(correct)
      progress
    end
  end
end
