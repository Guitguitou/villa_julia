Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false

  # Documents : disque du volume persistant par défaut (:local).
  # Pour basculer sur l'Object Storage Scaleway (75 Go gratuits) : définir
  # ACTIVE_STORAGE_SERVICE=scaleway + les identifiants S3 (voir storage.yml).
  config.active_storage.service = ENV.fetch("ACTIVE_STORAGE_SERVICE", "local").to_sym

  config.force_ssl = true
  config.log_level = :info
  config.log_tags = [:request_id]

  config.action_mailer.perform_caching = false

  config.i18n.fallbacks = true

  config.active_record.dump_schema_after_migration = false

  config.hosts << ENV["APP_HOST"] if ENV["APP_HOST"]
end
