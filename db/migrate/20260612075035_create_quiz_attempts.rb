class CreateQuizAttempts < ActiveRecord::Migration[8.1]
  def change
    create_table :quiz_attempts do |t|
      t.integer :user_id
      t.integer :quiz_id
      t.integer :study_group_id
      t.integer :score
      t.integer :total

      t.timestamps
    end
  end
end
