package cocon.service.product;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.model.Favorite;
import cocon.model.Product;
import cocon.service.CommandProcess;
import cocon.dao.FavoriteDao;
import cocon.dao.ProductDao;

public class PdContentAction implements CommandProcess {

    @Override
    public String requestPro(HttpServletRequest request, HttpServletResponse response) {
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("memid") == null) {
            System.out.println("PdErmtAction ==> 세션이 없거나 로그인되지 않은 상태");
            return "/views/member/loginForm.jsp";
        }

        int memid = (int) session.getAttribute("memid");

        // 전달 받은 매개변수 저장
        int prodno = Integer.parseInt(request.getParameter("prodno"));
        String pageNum = request.getParameter("pageNum");
        String field = request.getParameter("field");

        ProductDao pd = ProductDao.getInstance();
        pd.readCountUpdate(prodno);
        Product product = pd.select(prodno);

        // 찜 정보 가져오기
        Favorite favorite1 = new Favorite(); 
        favorite1.setMemid(memid); 
        favorite1.setProdno(prodno); 

        FavoriteDao fd = FavoriteDao.getInstance();
        Favorite favorite2 = fd.select(favorite1);  // favorite2는 table에서 읽어온 데이터
        
        int fv_result = 0;
        if (favorite2 != null && favorite2.getDel().equals("n")) fv_result = 1;
        
        // jsp에서 사용할 값 저장
        request.setAttribute("product", product);
        request.setAttribute("pageNum", pageNum);
        request.setAttribute("field", field);
        request.setAttribute("fv_result", fv_result);

        return "/views/product/pdContent";  // pcContent.jsp
    }

}
