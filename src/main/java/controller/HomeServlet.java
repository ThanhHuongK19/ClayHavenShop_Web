package controller;

import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.util.*;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.stream.Collectors;
import model.Product;
import service.ProductsService;


@WebServlet(name = "HomeServlet", urlPatterns = {"/HomeServlet"})
public class HomeServlet extends HttpServlet {

    private final ProductsService proService = new ProductsService();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        //b1: get data from database
        String keyword = request.getParameter("keyword");
        String sort = request.getParameter("sort");
        List<Product> pro = proService.getAllProducts();
        if (pro == null) {
            pro = new ArrayList<>();
        }
        //Phan search
        if (keyword != null && !keyword.trim().isEmpty()) {
            String searchTerm = keyword.trim().toLowerCase();
            pro = pro.stream()
                    .filter(p -> p.getName() != null && p.getName().toLowerCase().contains(searchTerm))
                    .collect(Collectors.toList());
            System.out.println("Keyword = " + keyword);
        }

        //Phan sort
        if (sort != null) {
            switch (sort) {
                case "price-asc" ->
                    pro.sort(Comparator.comparing(Product::getPrice));
                case "price-desc" ->
                    pro.sort(Comparator.comparing(Product::getPrice).reversed());
                case "name-asc" ->
                    pro.sort(Comparator.comparing(Product::getName));
                case "name-desc" ->
                    pro.sort(Comparator.comparing(Product::getName).reversed());
            }
        }

        //b2: set data to jsp
        request.setAttribute("list", pro);
        
        //Chia Page
        ProductsService PService = new ProductsService();
        int totalItem = PService.getTotalProduct();
        int itemPerPage = 8;
        int pages = (int) Math.ceil((double) totalItem / itemPerPage);
        
        int currentPage = 1;
        String currentPageInput = request.getParameter("page");
        if(currentPageInput != null){
            try{
                currentPage = Integer.parseInt(currentPageInput);
                if(currentPage > 1) currentPage = 1;
                if(currentPage > pages) currentPage = pages;
            } catch(NumberFormatException e){
                currentPage = 1;
            }
        }
        
        //Tinh offset cho SQL
        int offset = (currentPage - 1) * itemPerPage;
        List<Product> listPro = proService.getProductsPaginated(offset, itemPerPage);
        request.setAttribute("listPro", listPro);
        request.setAttribute("totalItem", totalItem);
        request.setAttribute("itemPerPage", itemPerPage);
        request.setAttribute("totalPages", pages);
        request.setAttribute("currentPage", currentPage);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("Home.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(HomeServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(HomeServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
