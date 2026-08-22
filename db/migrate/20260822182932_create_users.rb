class CreateUsers < ActiveRecord::Migration[8.2]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :name
      t.string :provider, null: false
      t.string :uid, null: false
      t.string :avatar_url
      t.string :member_ref

      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, [ :provider, :uid ], unique: true
    add_index :users, :member_ref, unique: true, where: "member_ref IS NOT NULL"
  end
end
