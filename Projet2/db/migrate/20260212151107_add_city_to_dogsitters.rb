class AddCityToDogsitters < ActiveRecord::Migration[8.0]
  def change
    add_reference :dogsitters, :city, null: false, foreign_key: true
  end
end
