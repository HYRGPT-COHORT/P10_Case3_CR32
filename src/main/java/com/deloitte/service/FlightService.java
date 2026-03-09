package com.deloitte.service;

import java.util.List;
import java.util.Map;

import com.deloitte.model.Flight;

public interface FlightService {
	int addFlight(Flight flight);
	List<Flight> getAllFlights();
	List<Flight> searchFlights(String source, String destination);
	Flight getFlightById(Long flightId);
	int updateCapacity(Long flightId, int capacity);
	List<Map<String,Object>> getFlightJourneyStatus();
	boolean flightNumberExists(String flightNumber);

}
