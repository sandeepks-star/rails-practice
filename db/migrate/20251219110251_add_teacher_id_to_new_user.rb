class AddTeacherIdToNewUser < ActiveRecord::Migration[8.1]
  def change
    add_reference :new_users, :teacher, foreign_key:{to_table: :new_users}, index: true
  end
end
