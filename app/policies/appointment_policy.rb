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
        scope.where(doctor_id: user.doctor.id)
      else
        scope.none
      end
    end
  end
end