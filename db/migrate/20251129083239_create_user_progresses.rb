class CreateUserProgresses < ActiveRecord::Migration[8.0]
  def change
    create_table :user_progresses do |t|
      t.references :user, null: false, foreign_key: true
      t.references :vocabulary, null: false, foreign_key: true
      t.integer :correct_count
      t.integer :incorrect_count
      t.datetime :last_practiced

      t.timestamps
    end
  end
end
