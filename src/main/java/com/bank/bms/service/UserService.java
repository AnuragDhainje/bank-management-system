package com.bank.bms.service;

import com.bank.bms.dto.UserRegistrationDto;
import com.bank.bms.entity.User;

import java.util.List;
import java.util.Optional;

public interface UserService {
    User registerUser(UserRegistrationDto registrationDto);
    User loginUser(String email, String password);
    Optional<User> findById(Long id);
    Optional<User> findByAccountNumber(String accountNumber);
    List<User> findAllUsers();
    User updateUser(Long id, UserRegistrationDto dto);
    void deleteUser(Long id);
    boolean existsByEmail(String email);
}
