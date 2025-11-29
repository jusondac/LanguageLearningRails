class CreateVocabularies < ActiveRecord::Migration[8.0]
  def change
    create_table :vocabularies do |t|
      t.string :word
      t.string :translation
      t.string :category
      t.string :level
      t.references :language, null: false, foreign_key: true

      t.timestamps
    end
  end
end
