class CreateStudyGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :study_groups do |t|
      t.string :name, null: false
      t.text :description
      t.integer :course_id, null: false
      t.integer :user_id, null: false
      t.integer :capacity

      t.timestamps
    end
    add_index :study_groups, :course_id
    add_index :study_groups, :user_id
  end
end
