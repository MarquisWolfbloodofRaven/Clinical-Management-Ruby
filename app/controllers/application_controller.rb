class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Require authentication for all controllers except Devise's controllers
  # so the sign_in and sign_up pages remain accessible to unauthenticated users.
  before_action :authenticate_user!, unless: :devise_controller?
end
