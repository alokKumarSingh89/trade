class BrokerConfig < ApplicationRecord
  belongs_to :user
  # Encrypt the credentials hash so it's never plain text in DB
  encrypts :encrypted_credentials

  # Serialize the hash
  serialize :encrypted_credentials, coder: JSON

  BROKERS = %w[dhan fyers zerodha angelone].freeze

  validates :broker_type, inclusion: { in: BROKERS }
  validates :name, :broker_type, presence: true
  # Scope to get only active configurations
  scope :active, -> { where(active: true) }

  # Define store accessors for all possible broker fields
  # This lets you do: @broker_config.client_id = "123"
  store_accessor :encrypted_credentials, :client_id, :access_token, :api_key, :api_secret, :secret_key,
                 :redirect_uri, :client_code,:password,:totp_secret
  
  # Validation logic: Ensure specific fields exist based on the broker_type
  validate :required_credentials_present

  private
  def required_credentials_present
    case broker_type
    when 'dhan'
      errors.add(:base, "client_id is required") if client_id.blank?
      if access_token.blank? && (api_key.blank? || api_secret.blank?)
        errors.add(:base, "Either access_token or both api_key & api_secret are required")
      end
    when 'fyers'
      errors.add(:base, "client_id is required") if client_id.blank?
      errors.add(:base, "secret_key is required") if secret_key.blank?
      errors.add(:base, "redirect_uri is required") if redirect_uri.blank?
    when 'zerodha'
      errors.add(:base, "api_key is required") if api_key.blank?
      errors.add(:base, "api_secret is required") if api_secret.blank?
    when 'angelone'
      errors.add(:base, "api_key is required") if api_key.blank?
      errors.add(:base, "client_code is required") if client_code.blank?
      errors.add(:base, "password is required") if password.blank?
      errors.add(:base, "totp_secret is required") if totp_secret.blank?
    end
  end
end

# Broker,Required Fields (in encrypted_credentials)
# Dhan,"client_id, access_token (or api_key & api_secret)"
# Fyers,"client_id, secret_key, redirect_uri"
# Zerodha,"api_key, api_secret"
# Angel One,"api_key, client_code, password, totp_secret"