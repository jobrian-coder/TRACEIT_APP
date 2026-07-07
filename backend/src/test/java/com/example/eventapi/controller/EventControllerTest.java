package com.example.eventapi.controller;

import com.example.eventapi.model.Event;
import com.example.eventapi.service.EventService;
import java.time.LocalDateTime;
import java.util.Map;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

public class EventControllerTest {

    private EventService eventService;
    private EventController eventController;

    @BeforeEach
    public void setUp() {
        eventService = Mockito.mock(EventService.class);
        eventController = new EventController(eventService);
    }

    @Test
    public void testCreateEvent_AsAdmin_Success() {
        Event event = new Event(
            "Admin Configured Concert",
            LocalDateTime.now().plusDays(5).withNano(0),
            "Nairobi Dome",
            "https://example.com/image.jpg",
            100.0,
            "Music",
            "Awesome Concert"
        );

        when(eventService.createEvent(any(Event.class))).thenReturn(event);

        ResponseEntity<?> response = eventController.createEvent(event, "Admin");

        assertEquals(HttpStatus.CREATED, response.getStatusCode());
        assertNotNull(response.getBody());
        Event created = (Event) response.getBody();
        assertEquals("Admin Configured Concert", created.getTitle());
    }

    @Test
    public void testCreateEvent_AsUser_Forbidden() {
        Event event = new Event(
            "User Unauthorized Concert",
            LocalDateTime.now().plusDays(5).withNano(0),
            "Nairobi Dome",
            "https://example.com/image.jpg",
            100.0,
            "Music",
            "Awesome Concert"
        );

        ResponseEntity<?> response = eventController.createEvent(event, "User");

        assertEquals(HttpStatus.FORBIDDEN, response.getStatusCode());
        assertNotNull(response.getBody());
        Map<?, ?> body = (Map<?, ?>) response.getBody();
        assertEquals("Access denied. Admin role required.", body.get("error"));
    }

    @Test
    public void testCreateEvent_MissingRole_Forbidden() {
        Event event = new Event(
            "Anonymous Concert",
            LocalDateTime.now().plusDays(5).withNano(0),
            "Nairobi Dome",
            "https://example.com/image.jpg",
            100.0,
            "Music",
            "Awesome Concert"
        );

        ResponseEntity<?> response = eventController.createEvent(event, null);

        assertEquals(HttpStatus.FORBIDDEN, response.getStatusCode());
        assertNotNull(response.getBody());
        Map<?, ?> body = (Map<?, ?>) response.getBody();
        assertEquals("Access denied. Admin role required.", body.get("error"));
    }
}
