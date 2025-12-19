class AddPriceToFlower < ActiveRecord::Migration[8.1]
  def change
    add_column :flowers, :price, :integer
  end
end
