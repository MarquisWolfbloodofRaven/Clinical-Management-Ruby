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

  private

  def set_default_role
    self.role ||= 'patient'
  end
end
