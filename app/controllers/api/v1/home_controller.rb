class Api::V1::HomeController < ApplicationController
  skip_before_action :verify_authenticity_token
  require "auto_load_rails_validation_api"
  include AutoLoadRailsValidationApi

  def index
    render json: { message: 'Welcome to the API!' }, status: :ok
  end

  def show
    render json: { message: 'This is the show action of Home controller.' }, status: :ok
  end

  def create
    render json: { message: 'This is the create action of Home controller.' }, status: :created
  end

  def update
    render json: { message: 'This is the update action of Home controller.' }, status: :ok
  end

  def destroy
    render json: { message: 'This is the destroy action of Home controller.' }, status: :no_content
  end
end
