class AddOwnersAndLimits < ActiveRecord::Migration[8.1]
  def change
    add_reference :categories, :creator, foreign_key: { to_table: :users }
    add_index :likes, %i[user_id article_id], unique: true
    change_column_default :users, :encrypted_password, from: 'password', to: ''
  end
end
