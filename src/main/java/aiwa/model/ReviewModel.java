
package aiwa.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletContext;

import aiwa.entity.Review;

public class ReviewModel {

    public List<Review> findByItemId(ServletContext context, int itemId) {

        List<Review> reviews = new ArrayList<>();

        try {
            Class.forName("org.sqlite.JDBC");

            Connection conn = DriverManager.getConnection(
                    "jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

            String sql = "select * from reviews where itemid = ?"
                    + "order by dateandtime DESC";

            PreparedStatement stmt = conn.prepareStatement(sql);

            stmt.setInt(1, itemId);

            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {

                Review review = new Review();

                review.setReviewId(rs.getInt("reviewid"));
                review.setItemId(rs.getInt("itemid"));
                review.setVisitorName(rs.getString("visitorname"));
                review.setRating(rs.getInt("rating"));
                review.setComment(rs.getString("comment"));
                review.setDateAndTime(rs.getString("dateandtime"));

                reviews.add(review);
            }

            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reviews;
    }

    public double getAverageRating(ServletContext context, int itemId) {

        try {
            Class.forName("org.sqlite.JDBC");

            Connection conn = DriverManager.getConnection(
                    "jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

            String sql = "select avg(rating) from reviews where itemid = ?";

            PreparedStatement stmt = conn.prepareStatement(sql);

            stmt.setInt(1, itemId);

            ResultSet rs = stmt.executeQuery();

            double average = 0;

            if (rs.next()) {
                average = rs.getDouble(1);
            }

            conn.close();

            return average;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    public int getReviewCount(ServletContext context, int itemId) {

        try {
            Class.forName("org.sqlite.JDBC");

            Connection conn = DriverManager.getConnection(
                    "jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

            String sql = "select count(*) from reviews where itemid = ?";

            PreparedStatement stmt = conn.prepareStatement(sql);

            stmt.setInt(1, itemId);

            ResultSet rs = stmt.executeQuery();

            int count = 0;

            if (rs.next()) {
                count = rs.getInt(1);
            }

            conn.close();

            return count;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }
    
    public boolean addReview(ServletContext context, Review review) {

        try {
            Class.forName("org.sqlite.JDBC");
            
            System.out.println("DATABASE PATH: "
                    + context.getRealPath("WEB-INF/teamwork04.db"));

            Connection conn = DriverManager.getConnection(
                    "jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

            String sql = "insert into reviews (itemid, visitorname, rating, comment) "
                    + "values (?, ?, ?, ?)";

            PreparedStatement stmt = conn.prepareStatement(sql);

            stmt.setInt(1, review.getItemId());
            stmt.setString(2, review.getVisitorName());
            stmt.setInt(3, review.getRating());
            stmt.setString(4, review.getComment());

            int result = stmt.executeUpdate();

            stmt.close();
            conn.close();

            return result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
        
        
    }
    

}
