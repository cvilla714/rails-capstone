Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false

  # Vercel answers over HTTPS and passes the request on
  config.assume_ssl = true

  # The server also serves the styles, scripts and images
  config.public_file_server.headers = { 'cache-control' => 'public, max-age=3600' }

  config.log_tags = [:request_id]
  config.logger = ActiveSupport::TaggedLogging.logger($stdout)
  config.log_level = :info
  config.active_support.report_deprecations = false
  config.active_record.dump_schema_after_migration = false
end
