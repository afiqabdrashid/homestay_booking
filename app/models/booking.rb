class Booking < ApplicationRecord
  belongs_to :homestay
  belongs_to :person
  
  validates :start_date, :end_date, presence: true
  validate :end_date_after_start_date
  validate :no_overlapping_bookings
  
  private
  
  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?
    
    if end_date < start_date
      errors.add(:end_date, "must be after the start date")
    end
  end
  
  def no_overlapping_bookings
    return if start_date.blank? || end_date.blank?
    
    overlapping = homestay.bookings.where.not(id: id).where(
      "(start_date <= ? AND end_date >= ?) OR (start_date <= ? AND end_date >= ?)",
      end_date, start_date, start_date, start_date
    )
    
    if overlapping.exists?
      errors.add(:base, "This homestay is already booked for the selected dates")
    end
  end
end
