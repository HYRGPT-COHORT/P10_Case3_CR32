package com.deloitte.serviceImpl;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.deloitte.dao.FlightDao;
import com.deloitte.model.Flight;
import com.deloitte.service.FlightService;
@Service
public class FlightServiceImpl implements FlightService {

	@Autowired
	private FlightDao flightDao;
	@Override
	public int addFlight(Flight flight) {
		return flightDao.addFlight(flight);
	
	}

	@Override
	public List<Flight> getAllFlights() {
		return flightDao.getAllFlights();
	
	}
	@Override
	public List<Map<String,Object>> getFlightJourneyStatus() {
	    return flightDao.getFlightJourneyStatus();
	}

	@Override
	public List<Flight> searchFlights(String source, String destination) {
		return flightDao.searchFlights(source, destination);
	}

	@Override
	public Flight getFlightById(Long flightId) {
		return flightDao.getFlightById(flightId);
	}

	@Override
	public int updateCapacity(Long flightId, int capacity) {
		return flightDao.updateCapacity(flightId, capacity);
	}

	@Override
	public boolean flightNumberExists(String flightNumber) {
		return flightDao.flightNumberExists(flightNumber);
	}

}
