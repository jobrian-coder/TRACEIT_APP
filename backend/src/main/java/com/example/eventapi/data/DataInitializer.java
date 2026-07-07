package com.example.eventapi.data;

import com.example.eventapi.model.Event;
import com.example.eventapi.repository.EventRepository;
import java.time.LocalDateTime;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private final EventRepository eventRepository;

    public DataInitializer(EventRepository eventRepository) {
        this.eventRepository = eventRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        if (eventRepository.count() == 0) {
            eventRepository.save(new Event(
                "Nairobi Tech Meetup",
                LocalDateTime.now().plusDays(2).withNano(0),
                "iHub Nairobi",
                "https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800&auto=format&fit=crop&q=60",
                15.0,
                "Technology",
                "Join us for an evening of networking and tech talks."
            ));
            eventRepository.save(new Event(
                "Open Air Music Festival",
                LocalDateTime.now().plusDays(10).withNano(0),
                "Uhuru Gardens",
                "https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=800&auto=format&fit=crop&q=60",
                50.0,
                "Music",
                "A full day of live music performances outdoors."
            ));
            eventRepository.save(new Event(
                "Premier League Watch Party",
                LocalDateTime.now().plusDays(4).withNano(0),
                "K1 Klubhouse",
                "https://images.unsplash.com/photo-1508098682722-e99c43a406b2?w=800&auto=format&fit=crop&q=60",
                10.0,
                "Sports",
                "Watch the biggest matches of the weekend with fellow fans."
            ));
            eventRepository.save(new Event(
                "Stand-Up Comedy Night",
                LocalDateTime.now().plusDays(7).withNano(0),
                "Kenya National Theatre",
                "https://images.unsplash.com/photo-1585699324551-f6c309eed262?w=800&auto=format&fit=crop&q=60",
                25.0,
                "Arts",
                "Laugh out loud with the best local comedians."
            ));
        }
    }
}
