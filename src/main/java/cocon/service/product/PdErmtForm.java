package cocon.service.product;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import cocon.service.CommandProcess;

public class PdErmtForm implements CommandProcess {
	public String requestPro(HttpServletRequest request, HttpServletResponse response) {
		return "/views/product/pdErmtForm";
	}
}