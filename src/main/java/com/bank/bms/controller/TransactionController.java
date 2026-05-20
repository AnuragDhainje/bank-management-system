package com.bank.bms.controller;

import com.bank.bms.entity.User;
import com.bank.bms.service.TransactionService;
import com.bank.bms.service.UserService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.math.BigDecimal;

@Controller
@RequestMapping("/transaction")
@RequiredArgsConstructor
public class TransactionController {

    private final TransactionService transactionService;
    private final UserService userService;

    @GetMapping("/deposit")
    public String showDepositForm() {
        return "deposit";
    }

    @PostMapping("/deposit")
    public String processDeposit(@RequestParam BigDecimal amount, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        try {
            transactionService.deposit(user, amount);
            model.addAttribute("success", "Deposit successful!");
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
        }
        return "deposit";
    }

    @GetMapping("/withdraw")
    public String showWithdrawForm() {
        return "withdraw";
    }

    @PostMapping("/withdraw")
    public String processWithdraw(@RequestParam BigDecimal amount, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        try {
            // refresh
            user = userService.findById(user.getId()).orElse(user);
            transactionService.withdraw(user, amount);
            model.addAttribute("success", "Withdrawal successful!");
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
        }
        return "withdraw";
    }

    @GetMapping("/transfer")
    public String showTransferForm() {
        return "transfer";
    }

    @PostMapping("/transfer")
    public String processTransfer(@RequestParam String receiverAccount, @RequestParam BigDecimal amount, HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        try {
            // refresh
            user = userService.findById(user.getId()).orElse(user);
            transactionService.transfer(user, receiverAccount, amount);
            model.addAttribute("success", "Transfer successful!");
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
        }
        return "transfer";
    }

    @GetMapping("/history")
    public String showHistory(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        model.addAttribute("transactions", transactionService.getTransactionHistory(user));
        return "history";
    }
}
