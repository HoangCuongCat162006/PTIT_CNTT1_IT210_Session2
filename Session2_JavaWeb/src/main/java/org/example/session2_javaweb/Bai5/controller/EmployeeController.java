package org.example.session2_javaweb.Bai5.controller;

import jakarta.servlet.http.HttpSession;
import org.example.hrportal.model.Employee;
import org.example.hrportal.service.EmployeeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeService employeeService;

    private boolean isNotLoggedIn(HttpSession session) {
        return session.getAttribute("loggedUser") == null;
    }

    @GetMapping("/employees")
    public String showEmployeeList(HttpSession session, Model model) {
        if (isNotLoggedIn(session)) {
            return "redirect:/login";
        }

        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("technicalTotalSalary", employeeService.getTechnicalDepartmentTotalSalary());
        return "employees/list";
    }

    @GetMapping("/employees/{code}")
    public String showEmployeeDetail(@PathVariable("code") String code,
                                     HttpSession session,
                                     Model model) {
        if (isNotLoggedIn(session)) {
            return "redirect:/login";
        }

        Employee employee = employeeService.getEmployeeByCode(code);
        model.addAttribute("employee", employee);
        return "employees/detail";
    }
}