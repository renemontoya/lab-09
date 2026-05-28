class OwnerPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      return scope.all if admin? || vet?
      return scope.where(user_id: user.id) if owner? && user.owner.present?

      scope.none
    end
  end

  def index?
    admin? || vet? || owner?
  end

  def index_nav?
    admin? || vet?
  end

  def show?
    admin? || vet? || owns_owner_record?(record)
  end

  def create?
    admin?
  end

  def update?
    admin? || owns_owner_record?(record)
  end

  def destroy?
    admin?
  end

  def permitted_attributes
    %i[first_name last_name email phone address]
  end
end
