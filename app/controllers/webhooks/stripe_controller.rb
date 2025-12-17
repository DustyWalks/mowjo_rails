class Webhooks::StripeController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    payload = request.body.read
    sig_header = request.env['HTTP_STRIPE_SIGNATURE']
    endpoint_secret = Rails.configuration.stripe[:signing_secret]
    event = nil

    try
      event = Stripe::Webhook.construct_event(
        payload, sig_header, endpoint_secret
      )
    rescue JSON::ParserError => e
      # Invalid payload
      render json: { message: e.message }, status: 400
      return
    rescue Stripe::SignatureVerificationError => e
      # Invalid signature
      render json: { message: e.message }, status: 400
      return
    end

    # Handle the event
    case event.type
    when 'checkout.session.completed'
      session = event.data.object
      handle_checkout_session(session)
    when 'invoice.payment_succeeded'
      # Extend subscription next_due date if needed
    when 'invoice.payment_failed'
      # Notify customer of failure
    end

    render json: { message: 'success' }
  end

  private

  def handle_checkout_session(session)
    # Find or create user/customer
    email = session.customer_details.email
    name = session.customer_details.name
    stripe_customer_id = session.customer
    
    # In a real app, we might use the Client email to link, or metadata
    # For this build, we'll create a new Customer record
    
    customer = Customer.find_or_create_by(email: email) do |c|
      c.name = name
      c.address = "Address from Stripe Payment" # Stripe doesn't always send address in session object unless asked
      c.stripe_customer_id = stripe_customer_id # hypothetical column, we used stripe_id on subscription though
      c.sub_status = 'active'
      c.last_service = Date.today
      c.next_due = Date.today + 7.days
      c.referral_code = "REF#{SecureRandom.hex(4).upcase}"
    end

    Subscription.create!(
      customer: customer,
      plan: 'standard',
      price: 188.00,
      status: 'active',
      stripe_id: session.subscription,
      referral_credits: 0
    )
    
    # Send Welcome Email (Simulated)
    # UserMailer.welcome(customer).deliver_later
  end
end
