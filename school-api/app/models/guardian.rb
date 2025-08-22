class Guardian < ApplicationRecord
  belongs_to :user
  has_many :guardian_students, dependent: :destroy
  has_many :students, through: :guardian_students
  
  validates :address, presence: true
  
  delegate :name, :email, :phone, :cpf, to: :user
end