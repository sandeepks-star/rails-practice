class ChangeTableName < ActiveRecord::Migration[8.1]
  def change
    rename_table :users, :persons
  end
end
