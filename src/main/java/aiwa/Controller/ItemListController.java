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


@WebServlet("/ItemListController")
public class ItemListController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		ItemModel model = new ItemModel();

	    String type = request.getParameter("type");

	    List<Item> items;

	    if (type == null || type.trim().isEmpty()) {
	        items = model.findAll(getServletContext());

	    } else {
	        items = model.findByType(getServletContext(), type);

	    }

	    request.setAttribute("items", items);
	    request.setAttribute("selectedType", type);

	    request.getRequestDispatcher("/itemListView.jsp")
	            .forward(request, response);
	}

}
