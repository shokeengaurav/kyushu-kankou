package aiwa.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletContext;

import aiwa.entity.Item;

public class ItemModel {

	public List<Item> getRankingItems(ServletContext context) {

		List<Item> items = new ArrayList<>();

		try {

			Class.forName("org.sqlite.JDBC");

			Connection conn = DriverManager.getConnection(
					"jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

			String sql = "SELECT * FROM items "
					+ "ORDER BY popularity DESC "
					+ "LIMIT 10";

			PreparedStatement stmt = conn.prepareStatement(sql);

			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {

				Item item = new Item();

				item.setId(rs.getInt("id"));
				item.setEngname(rs.getString("engname"));
				item.setPrefecture(rs.getString("prefecture"));
				item.setType(rs.getString("type"));
				item.setTicket(rs.getInt("ticket"));
				item.setImage(rs.getString("image"));
				item.setVideo(rs.getString("video"));
				item.setBesttimetovisit(rs.getInt("besttimetovisit"));
				item.setDetail(rs.getString("detail"));
				item.setName(rs.getString("name"));
				item.setAccess(rs.getString("access"));
				item.setOpeninghours(rs.getString("openinghours"));
				item.setPopularity(rs.getDouble("popularity"));
				item.setParking(rs.getString("parking"));
				item.setAddress(rs.getString("address"));

				items.add(item);
			}

			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return items;
	}

	public List<Item> searchItems(ServletContext context, String keyword) {

		List<Item> items = new ArrayList<>();

		if (keyword == null || keyword.trim().isEmpty()) {
			return items;
		}

		keyword = keyword.trim();

		try {

			Class.forName("org.sqlite.JDBC");

			Connection conn = DriverManager.getConnection(
					"jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

			String sql = "SELECT * FROM items "
					+ "WHERE name LIKE ? "
					+ "OR engname LIKE ? "
					+ "OR prefecture LIKE ? "
					+ "OR type LIKE ?";

			PreparedStatement stmt = conn.prepareStatement(sql);

			String searchWord = "%" + keyword + "%";

			stmt.setString(1, searchWord);
			stmt.setString(2, searchWord);
			stmt.setString(3, searchWord);
			stmt.setString(4, searchWord);

			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {

				Item item = new Item();

				item.setId(rs.getInt("id"));
				item.setEngname(rs.getString("engname"));
				item.setPrefecture(rs.getString("prefecture"));
				item.setType(rs.getString("type"));
				item.setTicket(rs.getInt("ticket"));
				item.setImage(rs.getString("image"));
				item.setVideo(rs.getString("video"));
				item.setBesttimetovisit(rs.getInt("besttimetovisit"));
				item.setDetail(rs.getString("detail"));
				item.setName(rs.getString("name"));
				item.setAccess(rs.getString("access"));
				item.setOpeninghours(rs.getString("openinghours"));
				item.setPopularity(rs.getDouble("popularity"));
				item.setParking(rs.getString("parking"));
				item.setAddress(rs.getString("address"));

				items.add(item);
			}

			conn.close();

		} catch (Exception e) {

			e.printStackTrace();

		}

		return items;
	}

	public List<Item> findByType(ServletContext context, String type) {

		List<Item> items = new ArrayList<>();

		try {

			Class.forName("org.sqlite.JDBC");

			Connection conn = DriverManager.getConnection(
					"jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

			String sql = "SELECT * FROM items WHERE type = ?";

			PreparedStatement stmt = conn.prepareStatement(sql);
			stmt.setString(1, type);

			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {

				Item item = new Item();

				item.setId(rs.getInt("id"));
				item.setEngname(rs.getString("engname"));
				item.setPrefecture(rs.getString("prefecture"));
				item.setType(rs.getString("type"));
				item.setTicket(rs.getInt("ticket"));
				item.setImage(rs.getString("image"));
				item.setVideo(rs.getString("video"));
				item.setBesttimetovisit(rs.getInt("besttimetovisit"));
				item.setDetail(rs.getString("detail"));
				item.setName(rs.getString("name"));
				item.setAccess(rs.getString("access"));
				item.setOpeninghours(rs.getString("openinghours"));
				item.setPopularity(rs.getDouble("popularity"));
				item.setParking(rs.getString("parking"));
				item.setAddress(rs.getString("address"));

				items.add(item);
			}

			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
		}

		return items;
	}

	public Item findByid(ServletContext context, int id) {

		try {
			Class.forName("org.sqlite.JDBC");

			Connection conn = DriverManager.getConnection(
					"jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

			String sql = "select * from items where id=?";

			PreparedStatement stmt = conn.prepareStatement(sql);

			stmt.setInt(1, id);

			ResultSet rs = stmt.executeQuery();

			if (rs.next()) {
				Item item = new Item();
				item.setId(rs.getInt("id"));
				item.setEngname(rs.getString("engname"));
				item.setPrefecture(rs.getString("prefecture"));
				item.setType(rs.getString("type"));
				item.setTicket(rs.getInt("ticket"));
				item.setImage(rs.getString("image"));
				item.setVideo(rs.getString("video"));
				item.setBesttimetovisit(rs.getInt("besttimetovisit"));
				item.setDetail(rs.getString("detail"));
				item.setName(rs.getString("name"));
				item.setAccess(rs.getString("access"));
				item.setOpeninghours(rs.getString("openinghours"));
				item.setPopularity(rs.getDouble("popularity"));
				item.setParking(rs.getString("parking"));
				item.setAddress(rs.getString("address"));

				conn.close();

				return item;
			}
			conn.close();

		} catch (Exception e) {
			e.printStackTrace();
		}
		return null;
	}

	public List<Item> findAll(ServletContext context) {

		List<Item> items = new ArrayList<>();

		try {

			Class.forName("org.sqlite.JDBC");

			Connection conn = DriverManager.getConnection(
					"jdbc:sqlite:" + context.getRealPath("WEB-INF/teamwork04.db"));

			String sql = "select * from items";

			PreparedStatement stmt = conn.prepareStatement(sql);

			ResultSet rs = stmt.executeQuery();

			while (rs.next()) {

				Item item = new Item();

				item.setId(rs.getInt("id"));
				item.setEngname(rs.getString("engname"));
				item.setPrefecture(rs.getString("prefecture"));
				item.setType(rs.getString("type"));
				item.setTicket(rs.getInt("ticket"));
				item.setImage(rs.getString("image"));
				item.setVideo(rs.getString("video"));
				item.setBesttimetovisit(rs.getInt("besttimetovisit"));
				item.setDetail(rs.getString("detail"));
				item.setName(rs.getString("name"));
				item.setAccess(rs.getString("access"));
				item.setOpeninghours(rs.getString("openinghours"));
				item.setPopularity(rs.getDouble("popularity"));
				item.setParking(rs.getString("parking"));
				item.setAddress(rs.getString("address"));

				items.add(item);
			}

			conn.close();

		} catch (Exception e) {

			e.printStackTrace();

		}

		return items;
	}
}
