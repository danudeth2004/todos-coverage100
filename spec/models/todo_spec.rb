require 'rails_helper'

RSpec.describe Todo, type: :model do
  it "create with valid title params" do
    todo = Todo.new(title: "test-title")
    expect(todo).to be_valid

    todo.save
    expect(todo).to eq(Todo.first)
  end

  it "create with invalid title params" do
    todo = Todo.new(title: nil)
    expect(todo).not_to be_valid
  end
end
