#!/usr/bin/env ruby
# frozen_string_literal: true

require 'json'
require 'net/http'
require 'uri'

KEY = 'f4c8b2e19a7d4036e5b9c1d84a6f2073'
HOST = 'phalanxduel.com'
KEY_LOCATION = "https://#{HOST}/#{KEY}.txt"

URLS = [
  "https://#{HOST}/",
  "https://#{HOST}/about-phalanx/",
  "https://#{HOST}/tools/battle-calculator/",
  "https://#{HOST}/library/",
  "https://#{HOST}/articles/",
  "https://#{HOST}/learn/rules/",
  "https://#{HOST}/learn/formal-specification/",
  "https://#{HOST}/learn/tutorials/",
  "https://#{HOST}/mastery/",
  "https://#{HOST}/mastery/mastery/",
  "https://#{HOST}/build-with-phalanx/",
  "https://#{HOST}/llms.txt"
].freeze

payload = {
  host: HOST,
  key: KEY,
  keyLocation: KEY_LOCATION,
  urlList: URLS
}.to_json

endpoints = [
  'https://api.indexnow.org/indexnow',
  'https://www.bing.com/indexnow',
  'https://yandex.com/indexnow'
]

puts "Submitting #{URLS.size} URLs for #{HOST} via IndexNow..."

endpoints.each do |ep|
  uri = URI.parse(ep)
  http = Net::HTTP.new(uri.host, uri.port)
  http.use_ssl = (uri.scheme == 'https')
  http.open_timeout = 10
  http.read_timeout = 10

  req = Net::HTTP::Post.new(uri.request_uri, {
    'Content-Type' => 'application/json; charset=utf-8',
    'User-Agent' => 'PhalanxDuel-IndexNow/1.0'
  })
  req.body = payload

  res = http.request(req)
  puts "  #{uri.host}: HTTP #{res.code}"
rescue StandardError => e
  warn "  #{uri.host}: #{e.message}"
end
