class AlertService
  def notify_admin(message)
    # Using ActionMailer to send email to myself
    UserMailer.admin_alert(message).deliver_later
  end
end
