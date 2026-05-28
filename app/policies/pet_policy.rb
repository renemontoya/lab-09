class PetPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      return scope.all if admin? || vet?
      return scope.where(owner: user.owner) if owner? && user.owner.present?

      scope.none
    end
  end

  def index?
    admin? || vet? || owner?
  end

  def show?
    admin? || vet? || owns_pet?(record)
  end

  def create?
    admin? || (owner? && user.owner.present?)
  end

  def update?
    admin? || owns_pet?(record)
  end

  def destroy?
    update?
  end

  def permitted_attributes
    attributes = %i[name species breed weight date_of_birth photo]
    admin? ? attributes + [:owner_id] : attributes
  end
end
