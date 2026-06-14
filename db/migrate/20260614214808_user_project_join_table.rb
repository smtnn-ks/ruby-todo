class UserProjectJoinTable < ActiveRecord::Migration[8.1]
  def change
    create_join_table :users, :projects do |t|
    end
  end
end
