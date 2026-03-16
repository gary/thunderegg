class Tasks::SearchApi
  include HTTParty
  base_uri "http://localhost:3001/tasks"

  def search(query)
    self.class.get("/searches", query: { query: query })
  end
end
