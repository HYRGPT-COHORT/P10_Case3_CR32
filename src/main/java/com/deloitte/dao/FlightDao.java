package com.deloitte.dao;

import java.util.List;
import java.util.Map;

import com.deloitte.model.Flight;

public interface FlightDao {

	int addFlight(Flight flight);

	List<Flight> getAllFlights();
	List<Map<String,Object>> getFlightJourneyStatus();

	List<Flight> searchFlights(String source, String destination);

	Flight getFlightById(Long flightId);
	

	int updateCapacity(Long flightId, int capacity);
	boolean flightNumberExists(String flightNumber);
}
