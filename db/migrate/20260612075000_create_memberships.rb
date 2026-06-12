class CreateMemberships < ActiveRecord::Migration[8.1]
  def change
    create_table :memberships do |t|
      t.integer :user_id, null: false
      t.integer :study_group_id, null: false

      t.timestamps
    end
    add_index :memberships, [ :user_id, :study_group_id ], unique: true
    add_index :memberships, :study_group_id
  end
end
