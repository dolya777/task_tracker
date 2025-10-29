class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description
      t.date :due_date
      t.boolean :completed, null: false, default: false
      t.references :project, null: true, foreign_key: true

      t.timestamps
    end
    add_index :tasks, :completed
    add_index :tasks, :due_date
  end
end


