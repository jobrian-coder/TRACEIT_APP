package com.example.eventapi.repository;

import com.example.eventapi.model.TicketOrder;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface TicketOrderRepository extends JpaRepository<TicketOrder, Long> {
    List<TicketOrder> findAllByOrderByPurchaseDateDesc();
}
