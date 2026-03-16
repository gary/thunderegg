class Tasks::Delete < ApplicationService
  attr_reader :api, :id

  def initialize(id, api: Tasks::RestApi.new)
    @api = api
    @id = id
  end

  def call
    result = @api.delete(id)

    true if result.no_content?
  end
end
