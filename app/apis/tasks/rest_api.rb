class Tasks::RestApi
  include HTTParty
  base_uri "http://localhost:3001"

  def tasks
    self.class.get("/tasks")
  end

  def create(**attrs)
    self.class.post("/tasks", query: { task: attrs })
  end

  def show(id)
    self.class.get("/tasks/#{id}")
  end

  def update(**attrs)
    id = attrs.fetch(:id)

    self.class.put("/tasks/#{id}", query: { task: attrs })
  end

  def delete(id)
    self.class.delete("/tasks/#{id}")
  end
end
