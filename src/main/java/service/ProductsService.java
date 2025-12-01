package service;

import database.ConnectionDB;
import model.Product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductsService {

    public List<Product> getAllProducts() {
        List<Product> newList = new ArrayList<>();

        String sql = "SELECT * FROM products";

        try (Connection conn = ConnectionDB.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery()) {

            if (rs != null) {
                while (rs.next()) {
                    Product pro = new Product();
                    pro.setId(rs.getInt("id"));
                    pro.setName(rs.getString("name"));
                    pro.setQuantity(rs.getInt("quantity"));
                    pro.setPrice(rs.getFloat("price"));
                    pro.setImgUrl(rs.getString("imgurl"));
                    pro.setDescription(rs.getString("description"));
                    newList.add(pro);
                }
            }
        } catch (SQLException e) {
            System.out.println("Error while fetching products: " + e.getMessage());
        }
        return newList;
    }

    public List<Product> searchProductByKeyword(String keyword) {
        List<Product> newList = new ArrayList<>();

        String sql = "SELECT * FROM products WHERE name LIKE ?";

        try (Connection conn = ConnectionDB.getConnection(); PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, "%" + keyword + "%");

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getInt("id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getFloat("price"));
                p.setImgUrl(rs.getString("imgurl"));
                newList.add(p);
            }
        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
        }
        return newList;
    }
    
    public Product getProductById(int id) {
        
        String sql = "SELECT * FROM products WHERE id = ?";
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Product product = new Product();
                product.setId(rs.getInt("id"));
                product.setName(rs.getString("name"));
                product.setPrice(rs.getFloat("price"));
                product.setImgUrl(rs.getString("imgurl"));
                product.setDescription(rs.getString("description"));
                return product;
            }

        } catch (SQLException e) {
            System.out.println("Error: " + e.getMessage());
        }
        return null;
    }
    
    // Dem all products trong shop
    public int getTotalProduct() throws SQLException{
        String sql = "select count(*) from products";
        try(Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()){
            
            if(rs.next()){
                return rs.getInt(1);
            }
            
        } catch (Exception e){
            System.out.println("Error: " + e.getMessage());
        }
        return 0;
    }
    
    //So luong san pham tren mot trang (8 san pham tren trang)
    public List<Product> getProductsPaginated(int pageIndex, int pageSize){
        List<Product> listPro = new ArrayList<>();
        String sql = "select * from products limit ? offset ?";
        try(Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)){
            
            ps.setInt(1, pageSize);
            ps.setInt(2, (pageIndex - 1) * pageSize);
            
            ResultSet rs = ps.executeQuery();
            
            while(rs.next()){
                Product p = new Product(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getInt("quantity"),
                    rs.getFloat("price"),
                    rs.getString("imgurl"),
                    rs.getString("description")
                );
                listPro.add(p);
            }
        } catch (SQLException e){
            System.out.println("Error: " + e.getMessage());
        }
        return listPro;
    }
}
