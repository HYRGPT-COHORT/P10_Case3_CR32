package com.deloitte.dao;

import java.util.List;

import com.deloitte.model.Booking;

public interface BookingDao {
	//insert booking
	int createBooking(Booking booking);
    // My Booking page
    List<Booking> getBookingsByUser(Long userId);
    //edit booking and cancel booking
    Booking getBookingById(Long bookingId);

    int updateBooking(Booking booking);

    int cancelBooking(Long bookingId);
}
