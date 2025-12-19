class SetDefaultToUser < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :name, from: nil, to: "No Name"
  end
end
