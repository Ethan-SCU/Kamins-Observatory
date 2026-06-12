class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.text :content, null: false
      t.integer :user_id, null: false
      t.integer :study_group_id, null: false
      t.string :font, default: "inherit"
      t.string :color, default: "#000000"

      t.timestamps
    end
  end
end
