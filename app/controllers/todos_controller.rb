class TodosController < ApplicationController
  before_action :set_todo, only: %i[ update destroy ]

  def index
    @todos = Todo.all
    @todo = Todo.new
  end

  def create
    @todo = Todo.new(todo_params)
    respond_to do |format|
      if @todo.save
        format.turbo_stream
        format.html { redirect_to root_path, notice: "Todo created successfully" }
      else
        format.html { redirect_to root_path, alert: "Failed to create Todo" }
      end
    end
  end

  def update
    respond_to do |format|
      if @todo.update(is_complete: !@todo.is_complete)
        format.turbo_stream
        format.html { redirect_to root_path, notice: "Todo updated successfully" }
      end
    end
  end

  def destroy
    @todo.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to root_path, notice: "Todo deleted successfully" }
    end
  end

  private
    def set_todo
      @todo = Todo.find_by(id: params[:id])
    end
    def todo_params
      params.require(:todo).permit(:title)
    end
end
