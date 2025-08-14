package cocon.service.product;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cocon.service.CommandProcess;

public class PdMainForm implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
	    System.out.println("여기");
		return "/views/product/pdMainForm";
	}
}