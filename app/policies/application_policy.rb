class ApplicationPolicy
  attr_reader :user, :record

  def initialize(user, record)
    raise Pundit::NotAuthorizedError, "must be logged in" unless user

    @user = user
    @record = record
  end

  def index?
    false
  end

  def show?
    false
  end

  def create?
    false
  end

  def new?
    create?
  end

  def update?
    false
  end

  def edit?
    update?
  end

  def destroy?
    false
  end

  def permitted_attributes
    []
  end

  class Scope
    attr_reader :user, :scope

    def initialize(user, scope)
      raise Pundit::NotAuthorizedError, "must be logged in" unless user

      @user = user
      @scope = scope
    end

    def resolve
      raise NotImplementedError, "#{self.class}#resolve must be implemented"
    end

    private

    def admin?
      user.admin?
    end

    def vet?
      user.vet?
    end

    def owner?
      user.owner?
    end
  end

  private

  def admin?
    user.admin?
  end

  def vet?
    user.vet?
  end

  def owner?
    user.owner?
  end

  def owns_owner_record?(owner_record)
    owner? && user.owner.present? && owner_record.user_id == user.id
  end

  def owns_pet?(pet)
    owner? && user.owner.present? && pet.owner_id == user.owner.id
  end

  def owns_appointment?(appointment)
    owner? && user.owner.present? && appointment.pet.owner_id == user.owner.id
  end

  def manages_vet_record?(vet_record)
    vet? && user.vet.present? && vet_record.user_id == user.id
  end

  def manages_appointment?(appointment)
    vet? && user.vet.present? && appointment.vet_id == user.vet.id
  end
end
