class Owner < ApplicationRecord
  belongs_to :user, optional: true
  has_many :pets, dependent: :destroy

  before_validation :normalize_email
  validates :first_name, :last_name, :phone, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validate :user_must_have_owner_role

  def full_name
    "#{first_name} #{last_name}".strip
  end

  private
  def normalize_email
    self.email = email.downcase.strip if email.present?
  end

  def user_must_have_owner_role
    return if user.blank? || user.owner?

    errors.add(:user, "must have the owner role")
  end
end
