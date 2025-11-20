class CreateTodos < ActiveRecord::Migration[8.1]
  def change
    create_table :todos do |t|
      t.string :title, null: false
      t.boolean :is_complete, null: false, default: false

      t.timestamps
    end
  end
end
