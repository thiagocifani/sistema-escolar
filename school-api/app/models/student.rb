class Student < ApplicationRecord
  belongs_to :school_class, optional: true
  has_many :guardian_students, dependent: :destroy
  has_many :guardians, through: :guardian_students
  has_many :attendances, dependent: :destroy
  has_many :grades, dependent: :destroy
  has_many :occurrences, dependent: :destroy
  has_many :tuitions, dependent: :destroy
  
  enum :status, { active: 0, inactive: 1, transferred: 2 }
  
  validates :name, presence: true
  validates :registration_number, uniqueness: true, allow_blank: true
  
  scope :active, -> { where(status: :active) }
  
  before_create :generate_registration_number
  
  def age
    return nil unless birth_date
    ((Date.current - birth_date) / 365.25).floor
  end
  
  private
  
  def generate_registration_number
    return if registration_number.present?
    
    year = Date.current.year
    last_number = Student.where("registration_number LIKE ?", "#{year}%")
                         .maximum(:registration_number)
                         &.last(4)&.to_i || 0
    
    self.registration_number = "#{year}#{(last_number + 1).to_s.rjust(4, '0')}"
  end
end