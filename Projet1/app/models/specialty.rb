class Specialty < ApplicationRecord
  has_many :doctor_specialties
  has_many :doctors, trough: :doctor_specialties
end
