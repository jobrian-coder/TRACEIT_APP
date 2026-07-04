package com.example.eventapi.service;

import com.example.eventapi.dto.OrderRequest;
import com.example.eventapi.exception.ResourceNotFoundException;
import com.example.eventapi.model.Event;
import com.example.eventapi.model.TicketOrder;
import com.example.eventapi.repository.EventRepository;
import com.example.eventapi.repository.TicketOrderRepository;
import java.time.LocalDateTime;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class OrderService {

    private final TicketOrderRepository orderRepository;
    private final EventRepository eventRepository;

    public OrderService(TicketOrderRepository orderRepository, EventRepository eventRepository) {
        this.orderRepository = orderRepository;
        this.eventRepository = eventRepository;
    }

    @Transactional
    public TicketOrder createOrder(OrderRequest request) {
        Event event = eventRepository.findById(request.getEventId())
                .orElseThrow(() -> new ResourceNotFoundException("Event not found with ID: " + request.getEventId()));

        double totalPrice = event.getPrice() * request.getQuantity();
        TicketOrder order = new TicketOrder(
                event,
                request.getQuantity(),
                totalPrice,
                LocalDateTime.now().withNano(0)
        );

        return orderRepository.save(order);
    }

    public List<TicketOrder> getAllOrders() {
        return orderRepository.findAllByOrderByPurchaseDateDesc();
    }
}
