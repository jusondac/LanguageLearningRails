# frozen_string_literal: true

module Exercises
  # Service for generating and checking Match exercises (Single Responsibility Principle)
  # Responsibility: Handle matching words with translations
  class MatchExerciseService < BaseExerciseService
    WORDS_PER_ROUND = 5

    def generate
      vocabularies = fetch_vocabularies
      return { error: "Not enough vocabulary" } if vocabularies.count < WORDS_PER_ROUND

      selected = vocabularies.sample(WORDS_PER_ROUND)

      {
        exercise_type: "match",
        words: selected.map { |v| { id: v.id, text: v.word } }.shuffle,
        translations: selected.map { |v| { id: v.id, text: v.translation } }.shuffle,
        pairs: selected.map { |v| { word_id: v.id, translation_id: v.id } }
      }
    end

    def check_answer(pairs)
      return { error: "Invalid data" } unless pairs.is_a?(Array)

      correct_count = 0
      incorrect_count = 0
      results = []

      pairs.each do |pair|
        vocabulary = Vocabulary.find_by(id: pair[:word_id])
        next unless vocabulary

        is_correct = pair[:word_id] == pair[:translation_id]
        record_progress(vocabulary, is_correct)

        results << {
          word_id: pair[:word_id],
          translation_id: pair[:translation_id],
          correct: is_correct
        }

        if is_correct
          correct_count += 1
        else
          incorrect_count += 1
        end
      end

      {
        results: results,
        correct_count: correct_count,
        incorrect_count: incorrect_count,
        total: pairs.length
      }
    end

    private

    def fetch_vocabularies
      Vocabulary
        .for_language(language.id)
        .by_category(category)
        .by_level(level)
    end
  end
end
