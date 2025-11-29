class UserProgress < ApplicationRecord
  belongs_to :user
  belongs_to :vocabulary

  # Validations
  validates :correct_count, numericality: { greater_than_or_equal_to: 0 }
  validates :incorrect_count, numericality: { greater_than_or_equal_to: 0 }

  # Callbacks
  before_validation :set_defaults, on: :create

  # Instance methods
  def accuracy_percentage
    total = correct_count + incorrect_count
    return 0 if total.zero?
    (correct_count.to_f / total * 100).round(2)
  end

  def record_attempt(correct)
    if correct
      increment!(:correct_count)
    else
      increment!(:incorrect_count)
    end
    touch(:last_practiced)
  end

  private

  def set_defaults
    self.correct_count ||= 0
    self.incorrect_count ||= 0
  end
end
