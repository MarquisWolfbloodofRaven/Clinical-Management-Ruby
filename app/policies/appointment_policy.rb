class AppointmentPolicy
  attr_reader :user, :appointment

  def initialize(user, appointment)
    @user = user
    @appointment = appointment
  end

  def index?
    user.admin? || user.doctor?
  end

  def show?
    user.admin? || (user.doctor? && appointment.doctor == user.doctor)
  end

  def create?
    user.admin? || user.doctor?
  end

  def new?
    create?
  end

  def update?
    user.admin? || (user.doctor? && appointment.doctor == user.doctor)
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
        # avoid calling `id` on nil. When doctor record exists, return their appointments.
        if user.doctor.present?
          scope.where(doctor_id: user.doctor.id)
        else
          scope.none
        end
      else
        scope.none
      end
    end
  end
end