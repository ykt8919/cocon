package cocon.service.product;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.ProductDao;
import cocon.model.Product;
import cocon.service.CommandProcess;
public class PdErmtAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
	    HttpSession session = request.getSession(false);

	    if (session == null || session.getAttribute("memid") == null) {
	        System.out.println("PdErmtAction ==> 세션이 없거나 로그인되지 않은 상태");
	        return "/views/member/loginForm.jsp";
	    }
	    // 전달받은 값 저장
	    int memid = (int) session.getAttribute("memid");
        String title = request.getParameter("title");
        String field = request.getParameter("field");
        String skills = request.getParameter("skills");
        int exper = Integer.parseInt(request.getParameter("exper"));
        String prodintro = request.getParameter("prodintro");
        if(prodintro==null) prodintro="";
        String price = request.getParameter("price");

        // insert용 product 객체 생성
        Product product = new Product();   // 화면에서 읽어온 데이터 저장
        
        // product 객체에 값 저장
        product.setMemid(memid);
        product.setField(field);
        product.setTitle(title);
        product.setSkills(skills);
        product.setExper(exper);
        product.setProdintro(prodintro);
        product.setPrice(price);

        int result = 0;
		ProductDao pd = ProductDao.getInstance();

        result = pd.insert(product);

		request.setAttribute("result", result);
		return "/views/product/pdErmt";
	}
}