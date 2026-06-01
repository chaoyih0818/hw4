class User < ApplicationRecord
  # Remove has_secure_password because the column is named "password", not "password_digest"
end