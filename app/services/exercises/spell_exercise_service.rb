# frozen_string_literal: true

module Exercises
  # Service for generating and checking Spell exercises (Single Responsibility Principle)
  # Responsibility: Handle word spelling exercises
  class SpellExerciseService < BaseExerciseService
    WORDS_PER_ROUND = 5

    def generate
      vocabularies = fetch_vocabularies
      return { error: "Not enough vocabulary" } if vocabularies.count < WORDS_PER_ROUND

      selected = vocabularies.sample(WORDS_PER_ROUND)

      {
        exercise_type: "spell",
        questions: selected.map do |v|
          {
            id: v.id,
            translation: v.translation,
            hint: generate_hint(v.word),
            word_length: v.word.length
          }
        end
      }
    end

    def check_answer(answers)
      return { error: "Invalid data" } unless answers.is_a?(Array)

      results = []
      correct_count = 0
      incorrect_count = 0

      answers.each do |answer|
        vocabulary = Vocabulary.find_by(id: answer[:id])
        next unless vocabulary

        user_answer = answer[:answer].to_s.strip.downcase
        correct_answer = vocabulary.word.downcase
        is_correct = user_answer == correct_answer

        record_progress(vocabulary, is_correct)

        results << {
          id: vocabulary.id,
          user_answer: answer[:answer],
          correct_answer: vocabulary.word,
          correct: is_correct,
          similarity: calculate_similarity(user_answer, correct_answer)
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
        total: answers.length
      }
    end

    private

    def fetch_vocabularies
      Vocabulary
        .for_language(language.id)
        .by_category(category)
        .by_level(level)
    end

    # Generate a hint by showing first letter and length
    def generate_hint(word)
      return "" if word.blank?
      first_letter = word[0]
      remaining = "_" * (word.length - 1)
      "#{first_letter}#{remaining}"
    end

    # Calculate Levenshtein distance for similarity
    def calculate_similarity(str1, str2)
      return 0 if str1.blank? || str2.blank?
      return 100 if str1 == str2

      distance = levenshtein_distance(str1, str2)
      max_length = [ str1.length, str2.length ].max
      similarity = ((max_length - distance).to_f / max_length * 100).round(2)
      [ similarity, 0 ].max
    end

    def levenshtein_distance(str1, str2)
      n = str1.length
      m = str2.length
      return m if n.zero?
      return n if m.zero?

      d = Array.new(n + 1) { Array.new(m + 1) }

      (0..n).each { |i| d[i][0] = i }
      (0..m).each { |j| d[0][j] = j }

      (1..n).each do |i|
        (1..m).each do |j|
          cost = str1[i - 1] == str2[j - 1] ? 0 : 1
          d[i][j] = [
            d[i - 1][j] + 1,      # deletion
            d[i][j - 1] + 1,      # insertion
            d[i - 1][j - 1] + cost # substitution
          ].min
        end
      end

      d[n][m]
    end
  end
end
