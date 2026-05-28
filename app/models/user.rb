class User < ApplicationRecord
  devise :database_authenticatable,
         :recoverable, :rememberable, :validatable

  has_one :owner, dependent: :nullify
  has_one :vet, dependent: :nullify

  validates :first_name, :last_name, presence: true
  enum :role, { owner: 0, vet: 1, admin: 2 }

  def full_name
    "#{first_name} #{last_name}".strip
  end
end
