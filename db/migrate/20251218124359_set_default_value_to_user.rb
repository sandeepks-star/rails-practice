class SetDefaultValueToUser < ActiveRecord::Migration[8.1]
  def change
    change_column_default :users, :status, from:nil, to:"unregistered"
  end
end
