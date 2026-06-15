class MainController < ApplicationController

	rate_limit to: 5, within: 2.minutes, only: :index, with: -> {
		redirect_to new_session_path, alert: "Rate limit exceeded. Try again later..."
	} 

	def index 
		
	end
end