class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true
validate :downcase_email

  validates :password,
    format: {
      with: /\A(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[@$!%*?&]).{8,}\z/,
      message: "must include uppercase, lowercase, number, and special character"
    },
    if: -> { password.present? }

  validate :password_matcher

  def password_matcher
    return if password.blank? || password_confirmation.blank?

    if password != password_confirmation
      errors.add(:password, "does not match the password confirmation")
    end
  end

  def downcase_email
    self.email = email.downcase
    end

    
  end