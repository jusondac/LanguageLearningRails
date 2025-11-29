class UserLanguage < ApplicationRecord
  belongs_to :user
  belongs_to :language

  # Validations
  validates :user_id, uniqueness: { scope: :language_id }
end
