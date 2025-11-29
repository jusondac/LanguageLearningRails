class CreateSentences < ActiveRecord::Migration[8.0]
  def change
    create_table :sentences do |t|
      t.string :text
      t.string :translation
      t.references :language, null: false, foreign_key: true
      t.string :category
      t.string :level

      t.timestamps
    end
  end
end
