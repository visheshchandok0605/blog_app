Rails.application.configure do
  config.after_initialize do
    Prosopite.scan
  end
end
