class AddColumnToUser < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :accept_terms_and_conditions, :boolean
  end
end
