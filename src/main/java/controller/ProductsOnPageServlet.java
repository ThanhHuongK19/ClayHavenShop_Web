package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import service.ProductsService;
import java.util.*;
import model.Product;

@WebServlet(name = "ProductsOnPageServlet", urlPatterns = {"/ProductsOnPageServlet"})
public class ProductsOnPageServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        try{
            int pageSize = 8;
            String pageParam = request.getParameter("pagination");
            int pageIndex = (pageParam != null) ? Integer.parseInt(pageParam) : 1;
            
            //Call service
            ProductsService proService = new ProductsService();
            int totalPro = proService.getTotalProduct();
            int totalPage = totalPro / pageSize;
            if(totalPro % pageSize != 0)
                totalPage++;
            
            List<Product> listPro = proService.getProductsPaginated(pageIndex, pageSize);
            
            // Send data to jsp
            request.setAttribute("listPro", listPro);
            request.setAttribute("totalP", totalPage);
            request.setAttribute("currentPage", pageIndex);
            
            request.getRequestDispatcher("HomeServlet").forward(request, response);
        } catch (Exception e){
            System.out.println("Error: " + e.getMessage());
        }
        
    }

// <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
/**
 * Handles the HTTP <code>GET</code> method.
 *
 * @param request servlet request
 * @param response servlet response
 * @throws ServletException if a servlet-specific error occurs
 * @throws IOException if an I/O error occurs
 */
@Override
protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(ProductsOnPageServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(ProductsOnPageServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
