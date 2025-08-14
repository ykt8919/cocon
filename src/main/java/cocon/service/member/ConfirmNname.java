package cocon.service.member;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import cocon.dao.MemberDao;
import cocon.model.Member;
import cocon.service.CommandProcess;

public class ConfirmNname implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		String nname = request.getParameter("nname");
		MemberDao md = MemberDao.getInstance();
		Member member = md.select_nname(nname);
		String msg = "";
		if (member == null) msg = "사용 가능한 닉네임입니다";
		else msg = "중복되니 다른 닉네임을 사용하세요";
		request.setAttribute("msg", msg);
        return "/views/member/confirmNname";
	}
}