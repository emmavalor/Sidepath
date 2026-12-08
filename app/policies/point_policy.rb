class PointPolicy < ApplicationPolicy
  # NOTE: Up to Pundit v2.3.1, the inheritance was declared as
  # `Scope < Scope` rather than `Scope < ApplicationPolicy::Scope`.
  # In most cases the behavior will be identical, but if updating existing
  # code, beware of possible changes to the ancestors:
  # https://gist.github.com/Burgestrand/4b4bc22f31c8a95c425fc0e30d7ef1f5

  def index?
    user&.admin?
  end

  def show?
    true
  end

  def new?
    create?
  end

  def create?
    user&.admin?
  end

  def edit?
    update?
  end

  def update?
    user&.admin?
  end

  def destroy?
    user&.admin?
  end

  def duplicate_new?
    duplicate_create?
  end

  def duplicate_create?
    user&.admin?
  end

  class Scope < ApplicationPolicy::Scope
    # only for index, automatic calling def
    def resolve
      user.admin? ? scope.all : scope.where(user: user)
    end
  end
end
