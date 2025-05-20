# app/services/quote_publisher.rb

require "bunny"

class QuotePublisher
  def self.publish(quote)
    connection = Bunny.new(
      host: ENV.fetch("RABBITMQ_HOST", "localhost"),
      port: ENV.fetch("RABBITMQ_PORT", 5672),
      username: ENV.fetch("RABBITMQ_USER", "guest"),
      password: ENV.fetch("RABBITMQ_PASS", "guest")
    )
    connection.start

    channel = connection.create_channel
    queue = channel.queue("quotes")

    payload = {
      id: quote.id,
      quote: quote.quote,
      author: quote.author
    }.to_json

    queue.publish(payload, persistent: true)

    connection.close
  end
end
