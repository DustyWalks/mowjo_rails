class MarketingService
  def add_subscriber(email, name)
    # Schedule Welcome Drip
    UserMailer.welcome_drip(email, name).deliver_later
    
    # Schedule Day 3 Nudge
    UserMailer.nudge_drip(email, name).deliver_later(wait: 3.days)
    
    # Schedule Day 7 Referral
    UserMailer.referral_drip(email, name).deliver_later(wait: 7.days)
  end
end
