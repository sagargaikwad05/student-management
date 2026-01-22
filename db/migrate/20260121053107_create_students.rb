class CreateStudents < ActiveRecord::Migration[8.1]
  def change
    create_table :students do |t|
      t.string :name
      t.string :standard
      t.string :div
      t.integer :age

      t.timestamps
    end
  end
end
