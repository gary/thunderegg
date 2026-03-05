class TasksApi
  include HTTParty
  base_uri "siphon"

  def initialize(service, page)
    @options = { query: { site: service, page: page } }
  end

  def tasks
    self.class.get("/tasks", @options)
  end
end
