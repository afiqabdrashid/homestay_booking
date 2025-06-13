class BookingsController < ApplicationController
  def create
    @homestay = Homestay.find(params[:homestay_id])
    @booking = @homestay.bookings.build(booking_params)
    @person = Person.new(person_params)

    if @person.save
      @booking.person = @person
      if @booking.save
        redirect_to homestay_path(@homestay), notice: 'Booking was successfully created.'
      else
        @person.destroy
        render 'homestays/show', status: :unprocessable_entity
      end
    else
      render 'homestays/show', status: :unprocessable_entity
    end
  end

  def my_bookings
    @bookings = Booking.joins(:person).where(people: { email: current_user.email })
  end

  private

  def booking_params
    params.require(:booking).permit(:start_date, :end_date)
  end

  def person_params
    params.require(:booking).require(:person).permit(:full_name, :email, :phone)
  end
end
