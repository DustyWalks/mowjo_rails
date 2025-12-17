class UserMailer < ApplicationMailer
  default from: 'snowmowjo@gmail.com'

  def admin_alert(message)
    @message = message
    mail(to: ENV['ADMIN_EMAIL'], subject: 'MowJo Admin Alert 🚨')
  end

  def welcome_drip(email, name)
    @name = name
    mail(to: email, subject: 'Welcome to Snow-Free Living! ❄️')
  end

  def nudge_drip(email, name)
    @name = name
    mail(to: email, subject: 'Your Fleet is Standing By 🚛')
  end

  def referral_drip(email, name)
    @name = name
    mail(to: email, subject: 'Get $50 Credit at MowJo 💸')
  end
end
