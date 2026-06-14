class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title, null: false, limit: 256
      t.text :description, limit: 1024
      t.references :author, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
