class DashboardsController < ApplicationController
  before_action :set_dashboard, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @dashboards = Dashboard.all
    respond_with(@dashboards)
  end

  def show
    respond_with(@dashboard)
  end

  def new
    @dashboard = Dashboard.new
    respond_with(@dashboard)
  end

  def edit
  end

  def create
    @dashboard = Dashboard.new(dashboard_params)
    @dashboard.save
    respond_with(@dashboard)
  end

  def update
    @dashboard.update(dashboard_params)
    respond_with(@dashboard)
  end

  def destroy
    @dashboard.destroy
    respond_with(@dashboard)
  end

  private
    def set_dashboard
      @dashboard = Dashboard.find(params[:id])
    end

    def dashboard_params
      params[:dashboard]
    end
end
