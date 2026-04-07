package re.b3_ss2_it210.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import re.b3_ss2_it210.model.Order;

import javax.servlet.ServletContext;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Controller
public class OrderController {

    @GetMapping("/orders")
    public String listOrders(HttpSession session, HttpServletRequest request, Model model) {
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        List<Order> orders = new ArrayList<>();
        orders.add(new Order("ORD001", "Macbook Pro M2", 45000000.0, new Date()));
        orders.add(new Order("ORD002", "iPhone 15 Pro", 28000000.0, new Date()));
        orders.add(new Order("ORD003", "Bàn phím cơ AKKO", 1500000.0, new Date()));

        model.addAttribute("orderList", orders); // Đẩy vào Request Scope

        ServletContext application = request.getServletContext();
        synchronized (application) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if (count == null) count = 0;
            application.setAttribute("totalViewCount", count + 1);
        }

        return "orders";
    }

}