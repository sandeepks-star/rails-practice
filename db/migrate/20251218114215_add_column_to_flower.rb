class AddColumnToFlower < ActiveRecord::Migration[8.1]
  def change
    add_column :flowers, :flower_type, :string
  end
end
