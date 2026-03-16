class Tasks::Create < ApplicationService
  attr_reader :api, :params

  def initialize(params, api: Tasks::RestApi.new)
    @api = api
    @params = params
  end

  def call
    task = @api.create(**params.to_h)

    Task.new.from_json(task.to_json)
  end
end
