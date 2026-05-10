require "active_record/fixtures"

fixtures_path = Rails.root.join("test/fixtures")

fixture_files = %w[
  users
  companies
  quotes
]

ActiveRecord::FixtureSet.create_fixtures(
  fixtures_path,
  fixture_files
)