class QuotesController < ApplicationController
  skip_forgery_protection only: [ :queue ]

  def random
    @quote = Quote.order("RANDOM()").first

    respond_to do |format|
      format.html # renders views/quotes/random.html.erb
      format.json { render json: @quote }
    end
  end

  def queue
    @quote = Quote.order("RANDOM()").first

    QuotePublisher.publish(@quote)

    respond_to do |format|
      format.json { render json: { states: "queued", quote: @quote } }
    end
  end
end
