# frozen_string_literal: true

module Exercises
  # Factory for creating exercise services (Factory Pattern + Dependency Inversion)
  # Responsibility: Create appropriate exercise service based on type
  class ExerciseFactory
    EXERCISE_TYPES = {
      "match" => MatchExerciseService,
      "spell" => SpellExerciseService,
      "fill" => FillExerciseService
    }.freeze

    class << self
      def create(exercise_type:, user:, language:, category: nil, level: nil)
        service_class = EXERCISE_TYPES[exercise_type]
        raise ArgumentError, "Unknown exercise type: #{exercise_type}" unless service_class

        service_class.new(
          user: user,
          language: language,
          category: category,
          level: level
        )
      end

      def available_types
        EXERCISE_TYPES.keys
      end
    end
  end
end
