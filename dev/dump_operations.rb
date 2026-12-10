# frozen_string_literal: true

# Prints every GraphQL operation the client sends, as JSON, for
# dev/check-graphql.mjs. See CONTRIBUTING.md, "Types".
#
# Usage: ruby dev/dump_operations.rb

require "json"
require_relative "../lib/anvil"

operations = [Anvil::GraphQL::Queries, Anvil::GraphQL::Mutations].flat_map do |mod|
  kind = mod.name.split("::").last.downcase
  mod.methods(false).sort.map { |name| ["#{kind}/#{name}", mod.public_send(name)] }
end

puts JSON.pretty_generate(operations.to_h)
