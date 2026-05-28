class Vet < ApplicationRecord
  belongs_to :user, optional: true
  has_many :appointments, dependent: :destroy

  before_validation :normalize_email

  validates :first_name, :last_name, :specialization, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validate :user_must_have_vet_role

  scope :by_specialization, ->(specialization) { where(specialization: specialization) }

  def full_name
    "#{first_name} #{last_name}".strip
  end

  private

  def normalize_email
    self.email = email.downcase.strip if email.present?
  end

  def user_must_have_vet_role
    return if user.blank? || user.vet?

    errors.add(:user, "must have the vet role")
  end
end
