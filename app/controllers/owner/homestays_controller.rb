class Owner::HomestaysController < ApplicationController
  before_action :require_owner
  before_action :set_homestay, only: [:show, :edit, :update, :destroy]

  def index
    @homestays = current_user.homestays
  end

  def show
  end

  def new
    @homestay = current_user.homestays.build
  end

  def create
    @homestay = current_user.homestays.build(homestay_params)

    if @homestay.save
      redirect_to owner_homestay_path(@homestay), notice: 'Homestay was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @homestay.update(homestay_params)
      redirect_to owner_homestay_path(@homestay), notice: 'Homestay was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @homestay.destroy
    redirect_to owner_homestays_path, notice: 'Homestay was successfully deleted.'
  end

  private

  def set_homestay
    @homestay = current_user.homestays.find(params[:id])
  end

  def homestay_params
    params.require(:homestay).permit(:name, :location, :description)
  end
end
