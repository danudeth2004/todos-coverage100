class TodosController < ApplicationController
  def index
    @todos = Todo.all
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)
    respond_to do |format|
      if @todo.save
        format.html { redirect_to root_path, notice: "Todo created successfully" }
      else
        format.html { redirect_to root_path, alert: "Failed to create Todo" }
      end
    end
  end

  private
    def todo_params
      params.require(:todo).permit(:title)
    end
end
