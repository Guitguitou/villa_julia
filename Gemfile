source "https://rubygems.org"

ruby file: ".tool-versions"

gem "rails", "8.1.3"

# Base de données : SQLite partout (local + prod sur volume persistant Scaleway)
gem "sqlite3", "2.9.5"

gem "puma", "~> 6.4"

# Déploiement : Kamal (natif Rails 8) + Thruster (HTTP/2, gzip, assets devant Puma)
gem "kamal", "2.12.0", require: false
gem "thruster", "0.1.22", require: false

# Front-end : Hotwire (Turbo + Stimulus), pas de framework CSS, JS via importmap
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "sprockets-rails"

# Auth maison (pas de Devise, on garde ça simple et lisible)
gem "bcrypt", "~> 3.1.7"

# Stockage des documents (Active Storage) — S3-compatible (Cloudflare R2 gratuit jusqu'à 10 Go)
gem "aws-sdk-s3", require: false
gem "image_processing", "~> 1.2"

gem "tzinfo-data", platforms: %i[windows jruby]
gem "bootsnap", require: false

group :development, :test do
  gem "debug", platforms: %i[mri windows]
end

group :development do
  gem "web-console"
end
