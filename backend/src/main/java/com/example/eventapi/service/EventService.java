package com.example.eventapi.service;

import com.example.eventapi.model.Event;
import com.example.eventapi.repository.EventRepository;
import java.util.List;
import org.springframework.stereotype.Service;

@Service
public class EventService {

    private final EventRepository eventRepository;

    public EventService(EventRepository eventRepository) {
        this.eventRepository = eventRepository;
    }

    public List<Event> getAllEvents(String search, String category) {
        // Treat empty strings as null so they are ignored by the JPQL query
        String normalizedSearch = (search != null && !search.trim().isEmpty()) ? search.trim() : null;
        String normalizedCategory = (category != null && !category.trim().isEmpty()) ? category.trim() : null;

        return eventRepository.searchEvents(normalizedCategory, normalizedSearch);
    }

    public Event getEventById(Long id) {
        return eventRepository.findById(id).orElse(null);
    }

    public Event createEvent(Event event) {
        return eventRepository.save(event);
    }
}
