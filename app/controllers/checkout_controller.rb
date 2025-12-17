class CheckoutController < ApplicationController
  def create
    price_id = params[:price_id] || ENV['STRIPE_PRICE_ID']
    
    # Create Stripe Checkout Session
    session = Stripe::Checkout::Session.create({
      mode: 'subscription',
      line_items: [{
        price: price_id,
        quantity: 1,
      }],
      success_url: success_url + "?session_id={CHECKOUT_SESSION_ID}",
      cancel_url: root_url,
      automatic_tax: { enabled: true },
      metadata: {
        # Real app would capture this from a form first or use Stripe's address collection
        source: 'landing_page'
      }
    })
    
    redirect_to session.url, allow_other_host: true, status: 303
  end

  def success
    # session_id = params[:session_id]
    # Verify session logic here
  end
end
