package com.deloitte.serviceImpl;

import java.util.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.BookingDao;
import com.deloitte.dao.TicketDao;
import com.deloitte.model.Booking;
import com.deloitte.service.BookingService;
@Service
public class BookingServiceImpl implements BookingService {
	@Autowired
    private BookingDao bookingDao;
	@Autowired
	private TicketDao ticketDao;

	@Override
    public int createBooking(Booking booking) {
        return bookingDao.createBooking(booking);
    }

    @Override
    public List<Booking> getBookingsByUser(Long userId) {
        return bookingDao.getBookingsByUser(userId);
    }
    @Override
    public Booking getBookingById(Long bookingId) {
        return bookingDao.getBookingById(bookingId);
    }

    @Override
    public int updateBooking(Booking booking) {
        return bookingDao.updateBooking(booking);
    }

    @Override
    public int cancelBooking(Long bookingId) {
    	ticketDao.cancelTicketByBookingId(bookingId);
        return bookingDao.cancelBooking(bookingId);
    }
	

}
