class Patient < ApplicationRecord
  has_many :appointments, dependent: :destroy
  has_many :doctors, through: :appointments
  belongs_to :user, optional: true

  # Validações
  validates :name, presence: true, length: { minimum: 2, maximum: 100 }
  validates :birth_date, presence: true
  validates :email, presence: true, 
                    uniqueness: true, 
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true, 
                    length: { minimum: 10, maximum: 15 },
                    format: { with: /\A[\d\s\(\)\-\+]+\z/ }
  validates :address, presence: true, length: { minimum: 10, maximum: 200 }
  validates :emergency_contact, presence: true

  # Validações customizadas
  validate :birth_date_cannot_be_in_future
  validate :must_be_at_least_18_years_old

  private

  def birth_date_cannot_be_in_future
    if birth_date.present? && birth_date > Date.today
      errors.add(:birth_date, "não pode ser no futuro")
    end
  end

  def must_be_at_least_18_years_old
    if birth_date.present? && birth_date > 18.years.ago
      errors.add(:birth_date, "paciente deve ter pelo menos 18 anos")
    end
  end
end