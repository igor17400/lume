class QuotesController < ApplicationController
  QUOTES = [
    { id: 1, quote: "Simplicity is the soul of efficiency.", author: "Austin Freeman" },
    { id: 2, quote: "Rails is magic. But it's also muscle.", author: "You" },
    { id: 3, quote: "Programs musty be written for people to read.", author: "Harold Abelson" }
  ]
  def random
    @quote = QUOTES.sample

    respond_to do |format|
      format.html # renders views/quotes/random.html.erb
      format.json { render json: @quote }
    end
  end
end
