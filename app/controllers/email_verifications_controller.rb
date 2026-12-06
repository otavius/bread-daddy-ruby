class EmailVerificationsController < ApplicationController
  allow_unauthenticated_access only: :show

  def show
    user = User.find_by_token_for(:email_verification, params[:token])

    if user
      user.verify! unless user.verified?
      redirect_to root_path, notice: "Email confirmed. Thank you!"
    else
      redirect_to root_path, alert: "That link is invalid or has expired."
    end
  end

  def create
    if Current.user.verified?
      redirect_to root_path, notice: "You're already verified."
    else
      UserMailer.with(user: Current.user).verify_email.deliver_later
      redirect_to root_path, notice: "Confifmation email sent."
    end
  end
end
