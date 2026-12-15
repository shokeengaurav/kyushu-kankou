
package aiwa.Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import aiwa.entity.Item;
import aiwa.entity.Review;
import aiwa.model.ItemModel;
import aiwa.model.ReviewModel;

@WebServlet("/ItemDetailController")
public class ItemDetailController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        if (id == null || id.trim().isEmpty()) {
            response.sendError(400, "ID is missing!");
            return;
        }

        try {

            int itemId = Integer.parseInt(id);

            ItemModel im = new ItemModel();

            Item item = im.findByid(
                    getServletContext(), itemId);

            if (item == null) {
                response.sendError(404, "Item not found!");
                return;
            }

            ReviewModel rm = new ReviewModel();

            List<Review> reviews = rm.findByItemId(
                    getServletContext(), itemId);

            double averageRating = rm.getAverageRating(
                    getServletContext(), itemId);

            int reviewCount = rm.getReviewCount(
                    getServletContext(), itemId);

            request.setAttribute("items", item);
            request.setAttribute("reviews", reviews);
            request.setAttribute("averageRating", averageRating);
            request.setAttribute("reviewCount", reviewCount);

            request.getRequestDispatcher("/itemDetailView.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(400, "Invalid item ID!");

        }
    }
}
