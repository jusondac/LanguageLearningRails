class Vocabulary < ApplicationRecord
  belongs_to :language

  # Associations
  has_many :user_progresses, dependent: :destroy

  # Validations
  validates :word, presence: true
  validates :translation, presence: true
  validates :category, presence: true
  validates :level, presence: true

  # Constants for categories
  CATEGORIES = [
    "essential",
    "all_words",
    "travelling",
    "food",
    "city",
    "numbers",
    "time",
    "a1_all_words",
    "a1_nouns",
    "a1_adjectives",
    "a1_verbs",
    "a2_all_words",
    "b1_all_words",
    "b2_all_words",
    "c1_all_words"
  ].freeze

  LEVELS = %w[A1 A2 B1 B2 C1].freeze

  # Scopes
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :by_level, ->(level) { where(level: level) if level.present? }
  scope :for_language, ->(language_id) { where(language_id: language_id) if language_id.present? }
end
