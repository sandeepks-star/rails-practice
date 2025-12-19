class ChangeColumn < ActiveRecord::Migration[8.1]
  def up
    change_column :flowers, :color, :text
  end

  def down
    change_column :flowers, :color, :string
  end
end
