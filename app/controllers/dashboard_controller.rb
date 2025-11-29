class DashboardController < ApplicationController
  def index
    @languages = Language.all
    @recent_progress = current_user.user_progresses
                                   .includes(:vocabulary)
                                   .order(last_practiced: :desc)
                                   .limit(10)
    
    if current_language
      @stats = calculate_user_stats
    end
  end

  private

  def calculate_user_stats
    progresses = current_user.user_progresses
                            .joins(:vocabulary)
                            .where(vocabularies: { language_id: current_language.id })
    
    {
      total_words: progresses.count,
      correct_total: progresses.sum(:correct_count),
      incorrect_total: progresses.sum(:incorrect_count),
      average_accuracy: calculate_average_accuracy(progresses)
    }
  end

  def calculate_average_accuracy(progresses)
    return 0 if progresses.empty?
    
    accuracies = progresses.map(&:accuracy_percentage)
    (accuracies.sum / accuracies.size).round(2)
  end
end
