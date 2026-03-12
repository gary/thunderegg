class TasksApi
  include HTTParty
  base_uri "http://localhost:3001"

  def tasks
    self.class.get("/tasks")
  end

  def create_task(**attrs)
    self.class.post("/tasks", query: { task: attrs })
  end
end
