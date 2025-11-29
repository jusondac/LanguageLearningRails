class ExercisesController < ApplicationController
  before_action :require_language_selection
  before_action :validate_exercise_type, only: [ :new, :create ]

  def new
    @exercise_type = params[:exercise_type]
    @category = params[:category]
    @level = params[:level]

    # Generate exercise using the factory pattern
    service = create_exercise_service(@exercise_type)
    @exercise_data = service.generate

    if @exercise_data[:error]
      redirect_to dashboard_index_path, alert: @exercise_data[:error]
    end
  end

  def create
    @exercise_type = params[:exercise_type]
    service = create_exercise_service(@exercise_type)

    # Check answers based on exercise type
    @results = case @exercise_type
    when "match"
                 service.check_answer(match_params)
    when "spell"
                 service.check_answer(spell_params)
    when "fill"
                 service.check_answer(fill_params)
    end

    respond_to do |format|
      format.html { render :results }
      format.json { render json: @results }
    end
  end

  private

  def create_exercise_service(type)
    Exercises::ExerciseFactory.create(
      exercise_type: type,
      user: current_user,
      language: current_language,
      category: params[:category],
      level: params[:level]
    )
  end

  def validate_exercise_type
    unless Exercises::ExerciseFactory.available_types.include?(params[:exercise_type])
      redirect_to dashboard_index_path, alert: "Invalid exercise type"
    end
  end

  def match_params
    params.require(:pairs).map do |pair|
      pair.permit(:word_id, :translation_id).to_h.symbolize_keys
    end
  end

  def spell_params
    params.require(:answers).map do |answer|
      answer.permit(:id, :answer).to_h.symbolize_keys
    end
  end

  def fill_params
    params.require(:answers).map do |answer|
      {
        id: answer[:id],
        words: answer[:words]
      }
    end
  end
end
