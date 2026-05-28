class AppointmentPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      return scope.all if admin?
      return scope.where(vet_id: user.vet.id) if vet? && user.vet.present?
      return scope.joins(pet: :owner).where(owners: { user_id: user.id }) if owner? && user.owner.present?

      scope.none
    end
  end

  def index?
    admin? || vet? || owner?
  end

  def show?
    admin? || manages_appointment?(record) || owns_appointment?(record)
  end

  def create?
    return true if admin?
    return user.vet.present? if vet?

    owner? && user.owner.present?
  end

  def update?
    admin? || manages_appointment?(record) || owns_appointment?(record)
  end

  def destroy?
    update?
  end

  def permitted_attributes
    attributes = %i[date reason status]
    return attributes + %i[pet_id vet_id] if admin?
    return attributes + [:pet_id] if vet?

    attributes + [:vet_id]
  end
end
