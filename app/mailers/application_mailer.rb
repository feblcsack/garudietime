class ApplicationMailer < ActionMailer::Base
  include Mailkick::UrlHelper

  default from: "GarudieTime <#{ENV.fetch("SMTP_FROM_EMAIL", "garudietime@localhost")}>"
  layout "mailer"
end
