class Language < ApplicationRecord
  # Associations
  has_many :vocabularies, dependent: :destroy
  has_many :sentences, dependent: :destroy
  has_many :user_languages, dependent: :destroy
  has_many :users, through: :user_languages

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :code, presence: true, uniqueness: true

  # Scopes
  scope :active, -> { where.not(vocabularies_count: 0) }
end
