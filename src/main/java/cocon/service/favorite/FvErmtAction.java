package cocon.service.favorite;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.FavoriteDao;
import cocon.dao.MemberDao;
import cocon.model.Favorite;
import cocon.model.Member;
import cocon.service.CommandProcess;
public class FvErmtAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
	    HttpSession session = request.getSession(false);

	    if (session == null || session.getAttribute("memid") == null) {
	        System.out.println("PdErmtAction ==> 세션이 없거나 로그인되지 않은 상태");
	        return "/views/member/loginForm.jsp";
	    }
	    // 전달받은 값 저장
        int memid = (int) session.getAttribute("memid");

	    int prodno = Integer.parseInt(request.getParameter("prodno"));
	    int pageNum = Integer.parseInt(request.getParameter("pageNum"));
	    
        // insert용 favorite 객체 생성
        Favorite favorite1 = new Favorite();   // 화면에서 읽어온 데이터 저장
        favorite1.setMemid(memid); 
        favorite1.setProdno(prodno); 

        FavoriteDao fd = FavoriteDao.getInstance();
        Favorite favorite2 = fd.select(favorite1);  // table에서 읽어온 데이터
        
        int result = 0;
        if (favorite2 == null) result = fd.insert(favorite1);
        else result = fd.update(favorite1);  // 이미 있는 데이터
        
        /* 페이지번호 주고 받기 */
		request.setAttribute("result", result);
		request.setAttribute("prodno", prodno);
		request.setAttribute("pageNum", pageNum);
		
		return "/views/favorite/fvErmt";
	}
}