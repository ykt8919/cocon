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

import cocon.model.Project;

public class ProjectDao {
	// single ton
	private static ProjectDao instance = new ProjectDao();
	private ProjectDao() {}
	public static ProjectDao getInstance() {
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
    public Project select(int prodno) {
        return session.selectOne("projectns.select", prodno);
    }
	public int insert(Project project) {
		return session.insert("projectns.insert", project);
	}
	public int update(Project project) {
		return session.update("projectns.update", project);
	}
	public int delete(int prodno) {
		return session.update("projectns.delete", prodno);
	}
	public int getTotal(int field) {
		return session.selectOne("projectns.getTotal", field);
	}
	public List<Project> list(int pastRow, int ROW_PER_PAGE, int field) {
		Map<String, Integer> map = new HashMap<String, Integer>();
		map.put("pastRow", pastRow);
		map.put("rowPerPage", ROW_PER_PAGE);
		map.put("field", field);
		return session.selectList("projectns.list",map);
	}
    public int readCountUpdate(int prodno) {
        return session.update("projectns.readCountUpdate", prodno);
    }
    public List<Project> projlist(Project project) {
        return session.selectList("projectns.projlist_buy", project);
    }

}