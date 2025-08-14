package cocon.service.project;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.ProjectDao;
import cocon.model.Project;
import cocon.service.CommandProcess;
public class PjErmtAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
	    HttpSession session = request.getSession(false);

	    if (session == null || session.getAttribute("memid") == null) {
	        System.out.println("PdErmtAction ==> 세션이 없거나 로그인되지 않은 상태");
	        return "/views/member/loginForm.jsp";
	    }
	    // 전달받은 값 저장
	    int memid = Integer.parseInt(request.getParameter("memid"));
	    int prodno = Integer.parseInt(request.getParameter("prodno"));
	    int pageNum = Integer.parseInt(request.getParameter("pageNum"));
        String revcon = request.getParameter("revcon");

        // insert용 project 객체 생성
        Project project = new Project();   // 화면에서 읽어온 데이터 저장
        
        // project 객체에 값 저장
        project.setMemid(memid);
        project.setProdno(prodno);
        project.setRevcon(revcon);

        int result = 0;
		ProjectDao pj = ProjectDao.getInstance();

        result = pj.insert(project);

        /* 페이지번호 주고 받기 */
		request.setAttribute("result", result);
		request.setAttribute("prodno", prodno);
		request.setAttribute("pageNum", pageNum);
		return "/views/project/pjErmt";
	}
}