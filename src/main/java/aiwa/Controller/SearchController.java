
package aiwa.Controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import aiwa.entity.Item;
import aiwa.model.ItemModel;

@WebServlet("/SearchController")
public class SearchController extends HttpServlet {

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("keyword");

        if (keyword == null) {
            keyword = "";
        }

        keyword = keyword.trim();

        ItemModel model = new ItemModel();

        List<Item> items = model.searchItems(
            getServletContext(), keyword
        );

        // Send results to JSP
        request.setAttribute("items", items);
        request.setAttribute("keyword", keyword);
        request.setAttribute("searchMode", true);

        request.getRequestDispatcher("/itemListView.jsp")
               .forward(request, response);
    }
}
