package cocon.service.mypage.contents;

import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.MemberDao;
import cocon.dao.ProductDao;
import cocon.dao.ProjectDao;
import cocon.model.Member;
import cocon.model.Product;
import cocon.model.Project;
import cocon.service.CommandProcess;

public class MyProject implements CommandProcess {

	@Override
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		HttpSession session = request.getSession();
		int memid =(int)(session.getAttribute("memid"));
		
		MemberDao md = MemberDao.getInstance();
		Member member = md.select(memid);
		  
		ProjectDao pjd = ProjectDao.getInstance();
		Project project = new Project();
		List<Project> myprojlist = pjd.projlist(project);
		
		final int ROW_PER_PAGE = 10;    // 한 페이지에 보여주는 갯수
        final int PAGE_PER_BLOCK = 5;  // 한 블럭에 보여주는 페이지 갯수
        
        int p_status = 4;
        
        String pageNum = request.getParameter("pageNum");
        System.out.println("ListAction.pageNum="+pageNum);
        if (pageNum == null || pageNum.equals(""))
            pageNum = "1";
        int currentPage = Integer.parseInt(pageNum);
        String status = request.getParameter("status");
        if (status == null || status.equals(""))
            p_status = 4;
        else
            p_status = Integer.parseInt(status);
		
        // pastRow(건너띌 갯수) : (페이지번호 - 1) * 페이지당 갯수               
        int pastRow = (currentPage - 1) * ROW_PER_PAGE;
        int total = pjd.getTotal(p_status);
        int number = total - pastRow  ;
        
        int startPage = currentPage - (currentPage-1)%PAGE_PER_BLOCK;  // 아랫단 블럭-시작페이지
        int endPage = startPage + PAGE_PER_BLOCK - 1;                  // 아랫단 블럭-끝페이지
        int totalPage=(int)Math.ceil((double)total/ROW_PER_PAGE);      // 총페이지
        
        if(totalPage < endPage) endPage=totalPage;
        
        // 전체 리스트에서 처음부터 건너뛸 갯수(pastRow)와 
        // DB에서 가져올 건수(한 페이지에 보여줄 건수:ROW_PER_PAGE), 상단에서 정의함.
        List<Project> list = pjd.list(pastRow, ROW_PER_PAGE, p_status);
        
        // jsp에 보낼 데이터를 setAttribute에 저장
        request.setAttribute("list", list);                     // DB에서 가져온 데이터
        request.setAttribute("number", number);                 // total - pastRow 
        request.setAttribute("currentPage", currentPage);       // 현재 페이지
        request.setAttribute("startPage", startPage);           // 아랫단 블럭-시작페이지
        request.setAttribute("endPage", endPage);               // 아랫단 블럭-끝페이지
        request.setAttribute("PAGE_PER_BLOCK", PAGE_PER_BLOCK); // 상단에서 정의
        request.setAttribute("totalPage", totalPage);           // 총페이지
        request.setAttribute("status", status);                 // 진행상태
		 
		request.setAttribute("projlist", myprojlist);
		request.setAttribute("project", project);
		request.setAttribute("member", member);


		return "/views/mypage/myproject";
	}

}
