# frozen_string_literal: true

# Axis: ActiveRecord version. The oldest leg (6.1) is also the gemspec floor —
# the two must move together.
AR_VERSIONS = {
  "ar-6.1" => "~> 6.1.0",
  "ar-7.0" => "~> 7.0.0",
  "ar-7.1" => "~> 7.1.0",
  "ar-7.2" => "~> 7.2.0",
  "ar-8.0" => "~> 8.0.0",
  "ar-8.1" => "~> 8.1.0"
}.freeze

AR_VERSIONS.each do |name, version|
  appraise name do
    gem "activerecord", version
  end
end
