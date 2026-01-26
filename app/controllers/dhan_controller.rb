class DhanController < ApplicationController
  include ActionView::RecordIdentifier
  before_action :authenticate_user!

  def update
    @broker_config = current_user.broker_configs.find(params[:id])
    service = DhanService.new(@broker_config)
    
    result = service.refresh_session

    if result[:success]
      @broker_config.update!(
        access_token: result[:access_token]
      )
      flash.now[:notice] = "Dhan Token Renewed via v2 API"
    else
      flash.now[:alert] = "Renewal Failed: #{result[:error]}"
    end

    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace("dashboard_#{dom_id(@broker_config)}", 
                                partial: "dashboard/broker_card", 
                                locals: { broker: @broker_config }),
          turbo_stream.prepend("flash_container", partial: "shared/flash")
        ]
      end
    end
  end
end