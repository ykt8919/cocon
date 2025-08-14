package cocon.service.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;
public class LoginAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		int result = 0;
		MemberDao md = MemberDao.getInstance();
		Member member = md.select_email(email);   
		if (member == null || member.getDel().equals("y"))  // 탈회
			result = -1; // 없는 아이디
		else if (member.getPassword().equals(password)) {
			HttpSession session = request.getSession();
			session.setMaxInactiveInterval(60 * 60 * 24);   // 2시간
			session.setAttribute("memid", member.getMemid());
			session.setAttribute("nname", member.getNname());
			session.setAttribute("email", member.getEmail());
			result = 1; // 성공
		}
		request.setAttribute("result", result);
		return "/views/member/login";
	}
}