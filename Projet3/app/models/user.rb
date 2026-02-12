class User < ApplicationRecord
  belongs_to :city
  has_many :gossips
  has_many :sent_private_messages, class_name: "PrivateMessage", foreign_key: "sender_id"
end
