class Doctor < ApplicationRecord
  has_many :appointments, dependent: :destroy
  has_many :patients, through: :appointments
  belongs_to :user, optional: true

  # Validações
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :specialty, presence: true
  validates :license_number, presence: true, uniqueness: true
  validates :email, presence: true, 
                    uniqueness: true, 
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true, 
                    length: { minimum: 10, maximum: 15 },
                    format: { with: /\A[\d\s\(\)\-\+]+\z/ }

  # Escopos
  scope :available, -> { where(available: true) }
  scope :by_specialty, ->(specialty) { where(specialty: specialty) }
  scope :search, ->(term) { where("name ILIKE ? OR specialty ILIKE ?", "%#{term}%", "%#{term}%") }
end