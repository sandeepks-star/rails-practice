class SetDefaultToFlower < ActiveRecord::Migration[8.1]
  def change
    change_column_default :flowers, :price, from: nil, to: 120
  end
end
