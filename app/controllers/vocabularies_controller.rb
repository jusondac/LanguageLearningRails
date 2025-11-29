class VocabulariesController < ApplicationController
  before_action :require_language_selection

  def index
    @category = params[:category]
    @level = params[:level]

    @vocabularies = current_language.vocabularies
                                    .by_category(@category)
                                    .by_level(@level)
                                    .order(:word)
                                    .page(params[:page])
                                    .per(50)

    @categories = Vocabulary::CATEGORIES
    @levels = Vocabulary::LEVELS
  end

  def show
    @vocabulary = current_language.vocabularies.find(params[:id])
    @progress = current_user.user_progresses.find_by(vocabulary: @vocabulary)
  end
end
