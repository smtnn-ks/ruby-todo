class Project < ApplicationRecord
  belongs_to :author, class_name: "User", foreign_key: "author_id"
  has_and_belongs_to_many :users

  has_many :tasks

  validates :title, presence: true
  validates :author, presence: true
  validates :users, length: { minimum: 1 }
end
