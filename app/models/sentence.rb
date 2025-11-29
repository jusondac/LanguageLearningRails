class Sentence < ApplicationRecord
  belongs_to :language

  # Validations
  validates :text, presence: true
  validates :translation, presence: true
  validates :category, presence: true
  validates :level, presence: true

  # Scopes
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :by_level, ->(level) { where(level: level) if level.present? }
  scope :for_language, ->(language_id) { where(language_id: language_id) if language_id.present? }

  # Instance methods
  def words_with_blanks(count = 1)
    words = text.split
    return text if words.length < count

    blank_indices = words.each_index.to_a.sample(count)
    words.map.with_index do |word, index|
      blank_indices.include?(index) ? "_____" : word
    end.join(" ")
  end

  def expected_words(count = 1)
    words = text.split
    return [] if words.length < count

    words.sample(count)
  end
end
