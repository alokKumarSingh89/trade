class BrokerConfigsController < ApplicationController
  before_action :set_broker_config, only: %i[edit update destroy]
  before_action :authenticate_user!

  def index
    @broker_configs = current_user.broker_configs
  end

  def new
    @broker_config = BrokerConfig.new
  end

  def edit
  end

  def create
    @broker_config = current_user.broker_configs.build(broker_config_params)

    respond_to do |format|
        if @broker_config.save
            format.turbo_stream {}
            format.html { redirect_to broker_configs_path, notice: 'Broker configuration created successfully.' }
        else
            format.html { render :new, status: :unprocessable_entity }
        end
    end
  end

  def update
    if @broker_config.update(broker_config_params)
      flash.now[:notice] = "Broker configuration updated successfully!"
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: [
            # 1. Replace the form with the updated card
            turbo_stream.replace(@broker_config, partial: "broker_config", locals: { broker_config: @broker_config }),
            # 2. Update the flash/toast container
            turbo_stream.prepend("flash_container", partial: "shared/flash")
          ]
        end
        format.html { redirect_to broker_configs_path, notice: "Broker updated!" }
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @broker_config.destroy
    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.remove(@broker_config) }
      format.html { redirect_to broker_configs_path, notice: 'Broker configuration deleted successfully.' }
    end
  end

  def toggle_status
    @broker_config = current_user.broker_configs.find(params[:id])
    # Flip the boolean
    @broker_config.update(active: !@broker_config.active)
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace(@broker_config, partial: "broker_config", locals: { broker_config: @broker_config }),
          turbo_stream.prepend("flash_container", partial: "shared/flash")
        ]
      end
      format.html { redirect_to broker_configs_path }
    end
  end
  private

  def set_broker_config
    @broker_config = BrokerConfig.find(params[:id])
  end

  def broker_config_params
    params.require(:broker_config).permit(:name, :broker_type, :active,:client_id, :access_token, :api_key, :api_secret, :secret_key,:redirect_uri, :client_code, :password, :totp_secret)
  end

end