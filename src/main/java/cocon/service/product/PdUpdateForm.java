package cocon.service.product;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.ProductDao;
import cocon.model.Product;
import cocon.service.CommandProcess;
public class PdUpdateForm implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
        /*
         * HttpSession session = request.getSession(); String id =
         * (String)session.getAttribute("id");
         */		
	    int prodno = Integer.parseInt(request.getParameter("prodno"));
	    int pageNum = Integer.parseInt(request.getParameter("pageNum"));
	    
	    ProductDao pd = ProductDao.getInstance();
		Product product = pd.select(prodno);
		
		// jsp에서 사용하도록 조치
		request.setAttribute("product", product);
		request.setAttribute("pageNum", pageNum);
		
		return "/views/product/pdUpdateForm";
	}
}