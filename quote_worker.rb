# quote_worker.rb

require "bunny"
require "json"

connection = Bunny.new(
  host: ENV.fetch("RABBITMQ_HOST", "localhost"),
  port: ENV.fetch("RABBITMQ_PORT", 5672),
  username: ENV.fetch("RABBITMQ_USER", "guest"),
  password: ENV.fetch("RABBITMQ_PASS", "guest")
)
connection.start

channel = connection.create_channel
queue = channel.queue("quotes")

puts "[*] Waiting for messages in 'quotes'. To exit please press CTRL+C"

queue.subscribe(block: true) do |_delivery_info, _properties, body |
  data = JSON.parse(body)
  puts "📥 Received quote: \"#{data["quote"]}\" — #{data["author"]}"
end
