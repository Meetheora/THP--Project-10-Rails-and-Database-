class CreateDogsitters < ActiveRecord::Migration[8.0]
  def change
    create_table :dogsitters do |t|
      t.string :name
      t.integer :age
      t.integer :price_per_hour

      t.timestamps
    end
  end
end
