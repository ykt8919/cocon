package cocon.service.product;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.ProductDao;
import cocon.service.CommandProcess;
public class PdDeleteAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		HttpSession session = request.getSession();

        int prodno = Integer.parseInt(request.getParameter("prodno"));
        int pageNum = Integer.parseInt(request.getParameter("pageNum"));

		ProductDao pd = ProductDao.getInstance();
		
		int result = pd.delete(prodno);

		request.setAttribute("result", result);
		request.setAttribute("pageNum", pageNum);

		return "/views/product/pdDelete";
	}
}