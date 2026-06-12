class CreateAnswerChoices < ActiveRecord::Migration[8.1]
  def change
    create_table :answer_choices do |t|
      t.string :content, null: false
      t.integer :question_id, null: false
      t.boolean :correct, default: false, null: false

      t.timestamps
    end
  end
end
