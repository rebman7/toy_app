class HomeController < ApplicationController

	

	def index
		#render "index" --> is redundant unless you are trying to costumize/ render to a different place that is not the default
	end

	def contact
		#redirect_to home_page_url -->this would redirect to the home page
		@name = "Rebecca Manna"
		@age = 22
		#render "index"
		#redirect_to home_page_url
	end

end