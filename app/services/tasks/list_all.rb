class Tasks::ListAll < ApplicationService
  attr_reader :api

  def initialize(api: Tasks::RestApi.new)
    @api = api
  end

  def call
    @api.tasks.map { |task| Task.new.from_json(task.to_json) }
  end
end
