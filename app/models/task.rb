class Task
  include ActiveModel::Model

  attr_accessor :body

  validates_each :body do |record, attr, value|
    # validates_presence_of :body
    record.errors.add attr, "is required" unless value
  end
end
