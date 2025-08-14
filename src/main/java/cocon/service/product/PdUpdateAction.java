package cocon.service.product;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cocon.dao.ProductDao;
import cocon.model.Product;
import cocon.service.CommandProcess;
public class PdUpdateAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
        // 전달받은 값 저장
        //int prodno = (int) session.getAttribute("prodno");
        
        int prodno = Integer.parseInt(request.getParameter("prodno"));
        int pageNum = Integer.parseInt(request.getParameter("pageNum"));

        String title = request.getParameter("title");
        String field = request.getParameter("field");
        String skills = request.getParameter("skills");
        int exper = Integer.parseInt(request.getParameter("exper"));
        String prodintro = request.getParameter("prodintro");
        if(prodintro==null) prodintro="";
        String price = request.getParameter("price");

        // update용 product 객체 생성
        Product product = new Product();   // 화면에서 읽어온 데이터 저장
        
        // product 객체에 값 저장
        // product.setMemid(memid);
        product.setField(field);
        product.setTitle(title);
        product.setSkills(skills);
        product.setExper(exper);
        product.setProdintro(prodintro);
        product.setPrice(price);
        product.setProdno(prodno);

        int result = 0;
        ProductDao pd = ProductDao.getInstance();

        result = pd.update(product);

        request.setAttribute("result", result);
        request.setAttribute("prodno", prodno);
        request.setAttribute("pageNum", pageNum);
        
        return "/views/product/pdUpdate";
	}
}