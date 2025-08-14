package cocon.service.product;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cocon.model.Product;
import cocon.model.Review;
import cocon.service.CommandProcess;
import cocon.dao.ProductDao;
import cocon.dao.ReviewDao;

public class PdListAction implements CommandProcess {
    public String requestPro(HttpServletRequest request, HttpServletResponse response) {
        // TODO Auto-generated method stub
        final int ROW_PER_PAGE = 10;    // 한 페이지에 보여주는 갯수
        final int PAGE_PER_BLOCK = 5;  // 한 블럭에 보여주는 페이지 갯수
        
        int i_field = 0;
        
        String pageNum = request.getParameter("pageNum");
        System.out.println("ListAction.pageNum="+pageNum);
        if (pageNum == null || pageNum.equals(""))
            pageNum = "1";
        int currentPage = Integer.parseInt(pageNum);
        String field = request.getParameter("field");
        if (field == null || field.equals(""))
            i_field = 0;
        else
            i_field = Integer.parseInt(field);

        // pastRow(건너띌 갯수) : (페이지번호 - 1) * 페이지당 갯수               
        int pastRow = (currentPage - 1) * ROW_PER_PAGE;
        ProductDao pd = ProductDao.getInstance();
        int total = pd.getTotal(i_field);
        int number = total - pastRow  ;
        
        int startPage = currentPage - (currentPage-1)%PAGE_PER_BLOCK;  // 아랫단 블럭-시작페이지
        int endPage = startPage + PAGE_PER_BLOCK - 1;                  // 아랫단 블럭-끝페이지
        int totalPage=(int)Math.ceil((double)total/ROW_PER_PAGE);      // 총페이지
        
        if(totalPage < endPage) endPage=totalPage;
        
        // 전체 리스트에서 처음부터 건너뛸 갯수(pastRow)와 
        // DB에서 가져올 건수(한 페이지에 보여줄 건수:ROW_PER_PAGE), 상단에서 정의함.
        List<Product> list = pd.list(pastRow, ROW_PER_PAGE, i_field);

        // 최근 등재 상품리스트
        List<Product> newList = pd.newList(i_field);

        // jsp에 보낼 데이터를 setAttribute에 저장
        request.setAttribute("list", list);                     // DB에서 가져오 데이터
        request.setAttribute("newList", newList);               // DB에서 가져오 데이터
        request.setAttribute("number", number);                 // total - pastRow 
        request.setAttribute("currentPage", currentPage);       // 현재 페이지
        request.setAttribute("startPage", startPage);           // 아랫단 블럭-시작페이지
        request.setAttribute("endPage", endPage);               // 아랫단 블럭-끝페이지
        request.setAttribute("PAGE_PER_BLOCK", PAGE_PER_BLOCK); // 상단에서 정의
        request.setAttribute("totalPage", totalPage);           // 총페이지
        request.setAttribute("field", field);                   // 분야

        // 리뷰...
        ReviewDao rd = ReviewDao.getInstance();
      //  Review review = new Review();
        List<Review> review_list = rd.list();
        request.setAttribute("review_list", review_list);

        return "/views/product/pdList";    // list.jsp인데 .jsp를 생략 가능하다.
    }
}
