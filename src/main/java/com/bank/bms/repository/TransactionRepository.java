package com.bank.bms.repository;

import com.bank.bms.entity.Transaction;
import com.bank.bms.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TransactionRepository extends JpaRepository<Transaction, Long> {

    @Query("SELECT t FROM Transaction t WHERE t.sender = :user OR t.receiver = :user ORDER BY t.date DESC")
    List<Transaction> findByUserOrderByDateDesc(@Param("user") User user);
}
