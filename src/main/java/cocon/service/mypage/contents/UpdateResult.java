package cocon.service.mypage.contents;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;

public class UpdateResult implements CommandProcess {

	@Override
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		HttpSession session = request.getSession();
		int memid =(int)(session.getAttribute("memid"));
//		int memid = 6;			//로그인 세션 없을 때 쓰는 가짜 데이터
		MemberDao md = MemberDao.getInstance();
		Member member = md.select(memid);
		request.setAttribute("member", member);

		try {
			String password = request.getParameter("password");
			String nname = request.getParameter("nname");
			String intro = request.getParameter("intro");
			String developer_f = request.getParameter("developer_f");
			int exper = Integer.parseInt(request.getParameter("exper"));
			
			member.setMemid(memid);
			member.setNname(nname);
			member.setPassword(password);
			member.setIntro(intro);
			member.setDeveloper_f(developer_f);
			member.setExper(exper);
		} catch (Exception e) {
			System.out.println(e.getMessage());
		}

		int result = md.update(member);
		request.setAttribute("result", result);
		
		return "/views/mypage/updateResult";
	}

}
