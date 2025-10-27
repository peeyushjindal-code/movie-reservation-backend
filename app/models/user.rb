class User < ApplicationRecord
  has_secure_password

  has_many :ratings
  has_many :reservations

  enum :role, { user: 'user', admin: 'admin' }

  after_initialize :set_default_role, if: :new_record?

  validates :email, uniqueness: true, allow_nil: true
  validates :phone_number, uniqueness: true, allow_nil: true
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }

  validate :email_or_phone_present

  private

  def set_default_role
    self.role ||= 'user'
  end

  def email_or_phone_present
    if email.blank? && phone_number.blank?
      errors.add(:base, "Either email or phone must be present")
    end
  end
end
