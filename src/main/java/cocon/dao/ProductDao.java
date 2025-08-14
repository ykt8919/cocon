package cocon.dao;

import java.io.IOException;
import java.io.Reader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import cocon.model.Product;

public class ProductDao {
	// single ton
	private static ProductDao instance = new ProductDao();
	private ProductDao() {}
	public static ProductDao getInstance() {
		return instance;		
	}
	private static SqlSession session; // mybatis 사용할 객체
	static { // 초기화블럭 자바 5장 75page 멤버변수 초기화 방법
		     // {}를 인스탄스 초기화블럭, static { } 클래스 변수 초기화 블럭
		try {
			Reader reader = Resources.getResourceAsReader("configuration.xml");
			SqlSessionFactory ssf=new SqlSessionFactoryBuilder().build(reader);
			session = ssf.openSession(true);
		} catch (IOException e) {
			System.out.println(e.getMessage());
		}		
	}
    public Product select(int prodno) {
        return session.selectOne("productns.select", prodno);
    }
	public int insert(Product product) {
		return session.insert("productns.insert", product);
	}
	public int update(Product product) {
		return session.update("productns.update", product);
	}
	public int delete(int prodno) {
		return session.update("productns.delete", prodno);
	}
	public int getTotal(int field) {
		return session.selectOne("productns.getTotal", field);
	}
	public List<Product> list(int pastRow, int ROW_PER_PAGE, int field) {
		Map<String, Integer> map = new HashMap<String, Integer>();
		map.put("pastRow", pastRow);
		map.put("rowPerPage", ROW_PER_PAGE);
		map.put("field", field);
		return session.selectList("productns.list",map);
	}
    public List<Product> newList(int field) {
        Map<String, Integer> map = new HashMap<String, Integer>();
        map.put("field", field);
        return session.selectList("productns.newList",map);
    }
    public int readCountUpdate(int prodno) {
        return session.update("productns.readCountUpdate", prodno);
    }
}