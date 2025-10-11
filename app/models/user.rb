class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable


  
  has_one :patient, dependent: :destroy
  has_one :doctor, dependent: :destroy

  validates :name, presence: true
  
    # Explicit roles mapping (string stored in DB). Using a constant + validation
    # to avoid issues with ActiveRecord::Enum in some environments.
    ROLES = {
      patient: 'patient',
      doctor: 'doctor',
      admin: 'admin'
    }.freeze

    validates :role, inclusion: { in: ROLES.values }, allow_nil: true

  after_initialize :set_default_role, if: -> { new_record? }
  # Helper method para acessar o doctor associado
  # Retorna o doctor associado ou instancia um novo (não salvo) se inexistir.
  # Uso: current_user.doctor_profile
  def doctor_profile
    doctor || build_doctor
  end

  # Convenience predicate helpers for role checks used in controllers/views
  def admin?
    role == ROLES[:admin]
  end

  def doctor?
    role == ROLES[:doctor]
  end

  def patient?
    role == ROLES[:patient]
  end

  private

  def set_default_role
    self.role ||= 'patient'
  end
end
