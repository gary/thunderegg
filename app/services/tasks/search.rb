class Tasks::Search < ApplicationService
  attr_reader :api, :query

  def initialize(query, api: Tasks::SearchApi.new)
    @api = api
    @query = query
  end

  def call
    result = @api.search(query)

    result.success? ? result.map { |task| Task.new(task) } : []
  end
end
