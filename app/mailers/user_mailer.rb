class UserMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.user_mailer.verify_email.subject
  #
  def verify_email
    @user = params[:user]
    @token = @user.generate_token_for(:email_verification)

    mail to: @user.email_address, subject: "Confirm your little Crumb account"
  end
end
