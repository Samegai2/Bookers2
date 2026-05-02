class HomesController < ApplicationController
  allow_unauthenticated_access

  def top
    redirect_to Current.user if authenticated?
  end

  def about
  end
end
