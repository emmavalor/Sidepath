class PathPolicy < ApplicationPolicy
  def show?
    record.user == user
  end

  def new?
    true
  end

  def create?
    true
  end

  def edit?
    record.user == user || user.admin?
  end

  def update?
    record.user == user || user.admin?
  end

  def navigation?
    record.user == user
  end

  def user_highlights?
    record.user == user
  end

  def find_highlight?
    record.user == user
  end

  def find_secret?
    record.user == user
  end

  def next_highlight?
    record.user == user
  end

  def destroy?
    record.user == user || user.admin?
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.where(user: user)
    end
  end
end
