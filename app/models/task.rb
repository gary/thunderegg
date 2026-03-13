class Task
  include ActiveModel::Model
  include ActiveModel::Serializers::JSON

  attr_accessor :body, :id, :created_at, :updated_at

  validates_each :body do |record, attr, value|
    # validates_presence_of :body
    record.errors.add attr, "is required" unless value
  end

  def persisted?
    id.present?
  end
end
