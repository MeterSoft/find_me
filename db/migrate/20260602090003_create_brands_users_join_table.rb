class CreateBrandsUsersJoinTable < ActiveRecord::Migration[8.0]
  def change
    create_join_table :brands, :users do |t|
      t.index [:brand_id, :user_id], unique: true
      t.index [:user_id, :brand_id]
    end
  end
end