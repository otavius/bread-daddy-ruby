class MenuController < ApplicationController
  allow_unauthenticated_access only: %i[index]
  def index
    @products = Product.active.order(:name)
  end
end
