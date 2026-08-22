# frozen_string_literal: true

# Stands in for the Console SSO handshake when the identity service at
# MACHINA_IDENTITY_URL isn't running locally. Opt in with
# MACHINA_AUTH_DISABLED=true; it is inert outside development.
#
# Rather than skipping +authenticate!+, this seats a fully-formed
# Machina::Authorized in Machina::Current, so +logged_in?+, +authorized+,
# +current_user+, and permission checks all behave exactly as they do behind
# real SSO.
module DevelopmentAuthentication
  extend ActiveSupport::Concern

  included do
    prepend_before_action :authenticate_as_developer!
  end

  class << self
    def enabled?
      Rails.env.development? && ENV["MACHINA_AUTH_DISABLED"] == "true"
    end

    # Every permission the manifest declares, so the stand-in session is never
    # the reason a page 403s.
    def permissions
      @permissions ||= manifest.fetch("permissions", []).map { |permission| permission["key"] }
    end

    private

    def manifest
      YAML.load_file(Rails.root.join("config/machina.yml"), aliases: true).fetch(Rails.env.to_s, {})
    end
  end

  private

  def authenticate_as_developer!
    Machina::Current.authorized ||= Machina::Authorized.new(developer_session)
  end

  def developer_session
    {
      "user" => developer_user,
      "organization" => { "id" => "dev-org", "name" => "Development", "slug" => "development", "role" => "organization-owner" },
      "workspace" => { "id" => "dev-workspace", "name" => "Development", "slug" => "development" },
      "session" => { "id" => "dev-session", "type" => "user" },
      "permissions" => DevelopmentAuthentication.permissions
    }
  end

  def developer_user
    email = ENV.fetch("MACHINA_DEV_EMAIL", "developer@#{User::ORG_EMAIL_DOMAIN}")
    { "id" => "dev-#{Digest::MD5.hexdigest(email)}", "email" => email, "name" => ENV.fetch("MACHINA_DEV_NAME", "Local Developer") }
  end
end
