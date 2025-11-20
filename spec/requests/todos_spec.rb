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
end
