package com.bank.bms.service;

import com.bank.bms.entity.Transaction;
import com.bank.bms.entity.User;

import java.math.BigDecimal;
import java.util.List;

public interface TransactionService {
    void deposit(User user, BigDecimal amount);
    void withdraw(User user, BigDecimal amount);
    void transfer(User sender, String receiverAccountNumber, BigDecimal amount);
    List<Transaction> getTransactionHistory(User user);
}
