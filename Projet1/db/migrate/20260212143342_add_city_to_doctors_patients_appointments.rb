class AddCityToDoctorsPatientsAppointments < ActiveRecord::Migration[8.0]
  def change
    add_reference :doctors, :city, null: true, foreign_key: true
    add_reference :patients, :city, null: true, foreign_key: true
    add_reference :appointments, :city, null: true, foreign_key: true
  end
end
