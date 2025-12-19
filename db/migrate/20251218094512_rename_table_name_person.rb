class RenameTableNamePerson < ActiveRecord::Migration[8.1]
  def change
    rename_table :persons, :users
  end
end
