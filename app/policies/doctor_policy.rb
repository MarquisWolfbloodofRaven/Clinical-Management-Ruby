class DoctorPolicy
  attr_reader :user, :doctor

  def initialize(user, doctor)
    @user = user
    @doctor = doctor
  end

  def index?
    user.admin? || user.doctor?
  end

  def show?
    user.admin? || user.doctor == doctor
  end

  def create?
    user.admin?
  end

  def new?
    create?
  end

  def update?
    user.admin? || user.doctor == doctor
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
        scope.where(id: user.doctor.id)
      else
        scope.none
      end
    end
  end
end