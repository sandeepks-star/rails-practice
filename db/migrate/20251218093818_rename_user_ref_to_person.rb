class RenameUserRefToPerson < ActiveRecord::Migration[8.1]
  def change
    rename_column :flowers, :user_id, :person_id
  end
end
