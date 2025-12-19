class CreateComments < ActiveRecord::Migration[8.1]
  def change
    create_table :comments do |t|
      t.text :context
      t.references :commentable, polymorphic: true
      t.timestamps
    end
  end
end
