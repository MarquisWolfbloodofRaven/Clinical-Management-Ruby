class Appointment < ApplicationRecord
  belongs_to :patient
  belongs_to :doctor
  
  validates :appointment_date, :status, presence: true
  validates :status, inclusion: { in: %w[agendada realizada cancelada] }
  
  validate :appointment_date_cannot_be_in_past
  validate :doctor_availability
  
  private
  
  def appointment_date_cannot_be_in_past
    if appointment_date.present? && appointment_date < DateTime.now
      errors.add(:appointment_date, "não pode ser no passado")
    end
  end
  
  def doctor_availability
    if doctor.present? && !doctor.available?
      errors.add(:doctor, "não está disponível para consultas")
    end
  end
end