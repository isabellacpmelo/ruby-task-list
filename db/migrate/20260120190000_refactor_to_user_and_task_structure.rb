class RefactorToUserAndTaskStructure < ActiveRecord::Migration[8.1]
  def change
    # 1. Create users table
    create_table :users do |t|
      t.string :name, null: false
      t.string :email, null: false
      t.timestamps
    end
    add_index :users, :email, unique: true

    # 2. Rename lists table to task_lists
    rename_table :lists, :task_lists

    # 3. Add user reference to task_lists
    add_reference :task_lists, :user, null: false, foreign_key: true
    add_column :task_lists, :description, :text

    # 4. Refactor items table to tasks
    rename_table :items, :tasks
    rename_column :tasks, :list_id, :task_list_id
    rename_column :tasks, :description, :title
    add_column :tasks, :description, :text
    add_column :tasks, :due_date, :date
    add_column :tasks, :priority, :integer, default: 0, null: false
    add_column :tasks, :position, :integer, default: 0, null: false
    change_column :tasks, :completed, :boolean, default: false, null: false

    # 5. Add indexes to tasks
    add_index :tasks, :completed
    add_index :tasks, :due_date
    add_index :tasks, :priority

    # 6. Update foreign key constraints
    remove_foreign_key :tasks, :lists if foreign_key_exists?(:tasks, :lists)
    add_foreign_key :tasks, :task_lists
  end
end
