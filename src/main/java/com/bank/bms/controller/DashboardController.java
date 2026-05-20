package com.bank.bms.controller;

import com.bank.bms.entity.User;
import com.bank.bms.service.TransactionService;
import com.bank.bms.service.UserService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
@RequiredArgsConstructor
public class DashboardController {

    private final UserService userService;
    private final TransactionService transactionService;

    @GetMapping("/dashboard")
    public String userDashboard(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        // refresh user data
        User user = userService.findById(loggedInUser.getId()).orElse(loggedInUser);
        session.setAttribute("loggedInUser", user);
        
        model.addAttribute("user", user);
        model.addAttribute("recentTransactions", transactionService.getTransactionHistory(user).stream().limit(5).toList());
        
        return "dashboard";
    }

    @GetMapping("/admin/dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        User loggedInUser = (User) session.getAttribute("loggedInUser");
        if (!"ADMIN".equalsIgnoreCase(loggedInUser.getRole())) {
            return "redirect:/dashboard";
        }

        model.addAttribute("users", userService.findAllUsers());
        return "admin-dashboard";
    }
}
