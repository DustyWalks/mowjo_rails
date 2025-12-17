class Admin::DashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_admin

  def index
    @customers_count = Customer.count
    @active_subs = Subscription.where(status: 'active').count
    @mrr = @active_subs * 188
    
    @customers = Customer.order(created_at: :desc).limit(10)
    
    # Chart Data
    @subs_by_status = Subscription.group(:status).count
    @revenue_over_time = Subscription.group_by_day(:created_at).sum(:price)
  end

  private

  def ensure_admin
    redirect_to root_path, alert: "Access Denied" unless current_user&.admin?
  end
end
