class QuotesController < ApplicationController
  def random
    @quote = Quote.order("RANDOM()").first

    respond_to do |format|
      format.html # renders views/quotes/random.html.erb
      format.json { render json: @quote }
    end
  end
end
