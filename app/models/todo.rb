class Todo < ApplicationRecord
  validates :title, presence: true
  default_scope -> { Todo.order(created_at: :desc) }
end
