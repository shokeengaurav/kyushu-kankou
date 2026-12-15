
package aiwa.Controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import aiwa.entity.Review;
import aiwa.model.ReviewModel;

@WebServlet("/ReviewController")
public class ReviewController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // 1. GET FORM DATA
            int itemId = Integer.parseInt(request.getParameter("itemId"));

            String visitorName = request.getParameter("visitorName");
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");

            // 2. VALIDATE DATA
            if (visitorName == null || visitorName.trim().isEmpty()
                    || comment == null || comment.trim().isEmpty()
                    || rating < 1 || rating > 5) {

                response.sendRedirect(request.getContextPath()
                        + "/ItemDetailController?id=" + itemId
                        + "&reviewError=invalid");

                return;
            }

            // 3. CREATE REVIEW
            Review review = new Review();

            review.setItemId(itemId);
            review.setVisitorName(visitorName.trim());
            review.setRating(rating);
            review.setComment(comment.trim());

            // 4. SAVE REVIEW
            ReviewModel rm = new ReviewModel();

            boolean success = rm.addReview(
                    getServletContext(), review);

            // 5. RETURN TO DETAIL PAGE
            if (success) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/ItemDetailController?id=" + itemId
                        + "&review=success");

            } else {

                response.sendRedirect(
                        request.getContextPath()
                        + "/ItemDetailController?id=" + itemId
                        + "&reviewError=save");

            }

        } catch (Exception e) {

            e.printStackTrace();
            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid review information.");

        }
    }
}
