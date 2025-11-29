class LanguagesController < ApplicationController
  skip_before_action :authenticate_user!, only: [ :index ]

  def index
    @languages = Language.all
  end

  def show
    @language = Language.find(params[:id])
  end

  def select
    language = Language.find(params[:id])
    current_user.select_language!(language)

    redirect_to dashboard_index_path, notice: "#{language.name} selected!"
  end
end
