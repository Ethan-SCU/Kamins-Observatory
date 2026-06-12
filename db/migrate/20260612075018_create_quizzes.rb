class CreateQuizzes < ActiveRecord::Migration[8.1]
  def change
    create_table :quizzes do |t|
      t.string :title, null: false
      t.integer :study_group_id, null: false
      t.integer :user_id, null: false
      t.boolean :published, default: false, null: false

      t.timestamps
    end
  end
end
