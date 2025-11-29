# frozen_string_literal: true

module Exercises
  # Service for generating and checking Fill exercises (Single Responsibility Principle)
  # Responsibility: Handle sentence fill-in-the-blank exercises
  class FillExerciseService < BaseExerciseService
    SENTENCES_PER_ROUND = 5
    BLANKS_PER_SENTENCE = 1

    def generate
      sentences = fetch_sentences
      return { error: "Not enough sentences" } if sentences.count < SENTENCES_PER_ROUND

      selected = sentences.sample(SENTENCES_PER_ROUND)

      {
        exercise_type: "fill",
        questions: selected.map do |sentence|
          missing_words = extract_missing_words(sentence)
          {
            id: sentence.id,
            sentence_with_blanks: sentence_with_blanks(sentence, missing_words),
            translation: sentence.translation,
            missing_word_positions: missing_words.map { |w| w[:position] },
            hints: missing_words.map { |w| w[:word].length }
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
        sentence = Sentence.find_by(id: answer[:id])
        next unless sentence

        user_answers = answer[:words].is_a?(Array) ? answer[:words] : [ answer[:words] ]
        missing_words = extract_missing_words(sentence)
        expected_words = missing_words.map { |w| w[:word].downcase }

        is_correct = user_answers.map(&:strip).map(&:downcase) == expected_words

        results << {
          id: sentence.id,
          user_answers: user_answers,
          correct_answers: missing_words.map { |w| w[:word] },
          correct: is_correct,
          full_sentence: sentence.text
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

    def fetch_sentences
      Sentence
        .for_language(language.id)
        .by_category(category)
        .by_level(level)
    end

    def extract_missing_words(sentence)
      words = sentence.text.split
      return [] if words.length < BLANKS_PER_SENTENCE

      # Select random word positions
      positions = (0...words.length).to_a.sample(BLANKS_PER_SENTENCE)
      positions.sort.map do |pos|
        {
          word: words[pos],
          position: pos
        }
      end
    end

    def sentence_with_blanks(sentence, missing_words)
      words = sentence.text.split
      missing_positions = missing_words.map { |w| w[:position] }

      words.map.with_index do |word, index|
        missing_positions.include?(index) ? "_____" : word
      end.join(" ")
    end
  end
end
