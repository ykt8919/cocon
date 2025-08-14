package cocon.service.mypage.contents;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;

public class MyMembershipCancel implements CommandProcess {

	@Override
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		HttpSession session = request.getSession();
		int memid =(int)(session.getAttribute("memid"));
		MemberDao md = MemberDao.getInstance();
		Member member = md.select(memid);
	
		request.setAttribute("member", member);
		
		return "/views/mypage/mymembershipcancel";
	}

}
