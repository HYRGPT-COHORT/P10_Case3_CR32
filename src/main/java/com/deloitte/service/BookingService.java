package com.deloitte.service;

import java.util.List;

import com.deloitte.model.Booking;

public interface BookingService {
	int createBooking(Booking booking);
   //fetch the booking for the login user
    List<Booking> getBookingsByUser(Long userId);
    Booking getBookingById(Long bookingId);

    int updateBooking(Booking booking);

    int cancelBooking(Long bookingId);
}
