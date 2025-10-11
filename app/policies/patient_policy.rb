class PatientPolicy
  attr_reader :user, :patient

  def initialize(user, patient)
    @user = user
    @patient = patient
  end

  def index?
    user.admin? || user.doctor?
  end

  def show?
    # Admins, doctors (for their patients) and the patient owner may view the record
    return true if user.admin?
    return true if user.doctor? && patient.doctors.include?(user.doctor)
    return true if user.patient? && patient.user_id == user.id
    false
  end

  def create?
    # Admins can create patients, and a signed-in user with role :patient
    # can create their own patient profile.
    user.admin? || user.patient?
  end

  def new?
    create?
  end

  def update?
    user.admin?
  end

  def edit?
    update?
  end

  def destroy?
    user.admin?
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      @user = user
      @scope = scope
    end

    def resolve
      if user.admin?
        scope.all
      elsif user.doctor?
        # If the user has role :doctor but no associated Doctor record yet,
        # return none to avoid calling `id` on nil. When doctor record exists,
        # return patients related to that doctor via appointments.
        if user.doctor.present?
          scope.joins(:appointments).where(appointments: { doctor_id: user.doctor.id }).distinct
        else
          scope.none
        end
      else
        scope.none
      end
    end
  end
end