package aiwa.util;

public class StringUtil {

	public static String toMoney(int num) {

		return String.format("%d", num);
	}

	public static String toBr(String str) {

		return str.replace("\r\n", "<br>");
	}

	public static String toStar(double rating) {

		String stars = "";

		for (int i = 0; i < ((int) rating); i++) {
			stars += "<i class='bi bi-star-fill fg-warning'></i>";
		}

		if (rating - (int) rating > 0) {
			stars += "<i class='bi bi-star-half fg-warning'></i>";
		}

		for (int i = 0; i < 5 - (int) rating; i++) {
			if (rating % 1 != 0) {
				if (i == 0)
					continue;
			}
			stars += "<i class='bi bi-star fg-warning'></i>";
		}

		return stars;

	}

}
