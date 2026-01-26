class DashboardController < ApplicationController
  before_action :authenticate_user!
  def index
    @brokers = current_user.broker_configs.where(active: true).order(created_at: :desc)
  end
end