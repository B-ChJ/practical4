package practical4;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/menu")
public class MenuController extends HttpServlet {

    private MenuService menuService = new MenuService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String spicy = request.getParameter("spicy");
        int price = Integer.parseInt(request.getParameter("price"));

        Menu menu = new Menu(name, spicy, price);
        menuService.addMenu(menu);

        response.sendRedirect("list.jsp");
    }
}