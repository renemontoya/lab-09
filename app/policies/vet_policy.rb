class VetPolicy < ApplicationPolicy
  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end

  def index?
    admin? || vet? || owner?
  end

  def show?
    admin? || vet? || owner?
  end

  def create?
    admin?
  end

  def update?
    admin? || manages_vet_record?(record)
  end

  def destroy?
    admin?
  end

  def permitted_attributes
    %i[first_name last_name email phone specialization]
  end
end
