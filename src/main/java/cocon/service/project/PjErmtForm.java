package cocon.service.project;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import cocon.model.*;
import cocon.service.CommandProcess;
import cocon.dao.*;

public class PjErmtForm implements CommandProcess {

    @Override
    public String requestPro(HttpServletRequest request, HttpServletResponse response) {
        // 전달 받은 매개변수 저장
        int prodno = Integer.parseInt(request.getParameter("prodno"));

        ProductDao pd = ProductDao.getInstance();
        Product product = pd.select(prodno);

        HttpSession session = request.getSession();
        int memid = (int) session.getAttribute("memid");

        // jsp에서 사용할 값 저장
        request.setAttribute("product", product);
        request.setAttribute("memid", memid);

        return "/views/project/pjErmtForm";
    }

}
