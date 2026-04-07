package org.example.session2_javaweb.bai3.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import org.example.session2_javaweb.bai3.model.Order;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Controller
public class OrderController {

    @GetMapping("/orders")
    public String showOrders(HttpSession session, ServletContext servletContext, Model model) {
        Object loggedUser = session.getAttribute("loggedUser");
        if (loggedUser == null) {
            return "redirect:/login";
        }

        List<Order> orderList = new ArrayList<>();
        orderList.add(new Order("DH001", "Bàn phím cơ", 850000, new Date()));
        orderList.add(new Order("DH002", "Chuột gaming", 450000, new Date()));
        orderList.add(new Order("DH003", "Tai nghe Bluetooth", 1200000, new Date()));
        orderList.add(new Order("DH004", "Màn hình 24 inch", 3200000, new Date()));

        model.addAttribute("orderList", orderList);

        synchronized (servletContext) {
            Integer count = (Integer) servletContext.getAttribute("totalViewCount");
            if (count == null) {
                count = 0;
            }
            count++;
            servletContext.setAttribute("totalViewCount", count);
        }

        return "orders";
    }
}