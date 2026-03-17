class Tasks::SearchesController < ApplicationController
  def index
    @results = Tasks::Search.call(search_params)
  end

  private

    def search_params
      params.require(:query)
    end
end
