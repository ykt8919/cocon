package cocon.service.member;
import java.sql.Date;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;
public class JoinAction implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		String nname = request.getParameter("nname");
		String developer_f = request.getParameter("developer_f");
		if(developer_f==null) developer_f="0";
		String intro = request.getParameter("intro");
		int exper=Integer.parseInt(request.getParameter("exper"));
//        if(exper==null) exper=0;
		
		Member member = new Member();   // 화면에서 읽어온 데이터 저장
	    member.setEmail(email);
	    member.setPassword(password);
	    member.setNname(nname);
	    member.setDeveloper_f(developer_f);
        member.setIntro(intro);
        member.setExper(exper);
		
		int result = 0;
		MemberDao md = MemberDao.getInstance();
		Member member1 = md.select_email(email);  // table에서 읽어온 데이터
		if (member1 == null) result = md.insert(member);
		else result = -1;  // 이미 있는 데이터
		
		request.setAttribute("result", result);
		return "/views/member/join";
	}
}