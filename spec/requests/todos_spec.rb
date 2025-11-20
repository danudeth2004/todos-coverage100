require 'rails_helper'

RSpec.describe "/todos", type: :request do
  describe "GET /todos" do
    it "renders a successful response" do
      Todo.create(title: "test-title")

      get "/todos"

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("test-title")
    end
  end

  describe "POST /todos" do
    it "creates todo with valid params" do
      post "/todos", params: { todo: { title: "new-title" } }
      follow_redirect!

      expect(response.body).to include("Todo created successfully")
      expect(response.body).to include("new-title")
    end

    it "not create todo with invalid params" do
      post "/todos", params: { todo: { title: nil } }
      follow_redirect!

      expect(response.body).to include("Failed to create Todo")
    end
  end

  describe "PATCH /todos/:id" do
    before { Todo.create(title: "test-title") }
    it "updated todo with valid is_completed params" do
      patch "/todos/#{Todo.first.id}", params: { todo: { is_complete: !Todo.first.is_complete } }

      follow_redirect!
      expect(Todo.first.is_complete).to eq(true)
      expect(response.body).to include("Todo updated successfully")
    end
  end

  describe "DELETE /todos/:id" do
    before { Todo.create(title: "test-title") }

    it "deletes the todo" do
      todo_count = Todo.count
      delete "/todos/#{Todo.first.id}"

      follow_redirect!
      expect(todo_count).not_to eq(Todo.count)
      expect(response.body).to include("Todo deleted successfully")
    end
  end
end
