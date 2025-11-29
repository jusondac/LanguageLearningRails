class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :user_languages, dependent: :destroy
  has_many :languages, through: :user_languages
  has_many :user_progresses, dependent: :destroy

  # Scopes
  scope :active, -> { where(created_at: 1.month.ago..) }

  # Instance methods
  def selected_language
    user_languages.find_by(selected: true)&.language
  end

  def select_language!(language)
    user_languages.update_all(selected: false)
    user_languages.find_or_create_by(language: language).update(selected: true)
  end
end
