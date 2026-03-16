class Tasks::Show < ApplicationService
  attr_reader :api, :id

  def initialize(id, api: Tasks::RestApi.new)
    @api = api
    @id = id
  end

  def call
    task = api.show(id)

    Task.new.from_json(task.to_json)
  end
end
