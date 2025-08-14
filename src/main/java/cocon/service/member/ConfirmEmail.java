package cocon.service.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;

public class ConfirmEmail implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		String email = request.getParameter("email");
		MemberDao md = MemberDao.getInstance();
		Member member = md.select_email(email);
		String msg = "";
		if (member == null) msg = "사용 가능한 이메일입니다";
		else msg = "중복되니 다른 이메일을 사용하세요";
		request.setAttribute("msg", msg);
		return "/views/member/confirmEmail";
	}
}