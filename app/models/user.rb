class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  has_many :authored_projects, class_name: "Project", foreign_key: "author_id"
  has_and_belongs_to_many :projects

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
