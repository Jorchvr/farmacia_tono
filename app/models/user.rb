class User < ApplicationRecord
  has_secure_password

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 8 },
                      format: { with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d]+\z/,
                      message: "debe incluir al menos una mayúscula, una minúscula y un número" },
                      if: -> { new_record? || !password.nil? }
end