class CreateUserLanguages < ActiveRecord::Migration[8.0]
  def change
    create_table :user_languages do |t|
      t.references :user, null: false, foreign_key: true
      t.references :language, null: false, foreign_key: true
      t.boolean :selected

      t.timestamps
    end
  end
end
