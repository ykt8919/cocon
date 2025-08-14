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

import cocon.model.Member;

public class MemberDao {
	// single ton
	private static MemberDao instance = new MemberDao();
	private MemberDao() {}
	public static MemberDao getInstance() {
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
    public Member select(int memid) {
        return session.selectOne("memberns.select", memid);
    }
    public Member select_email(String email) {
        return session.selectOne("memberns.select_email", email);
    }
    public Member select_nname(String nname) {
        return session.selectOne("memberns.select_nname", nname);
    }
	public int insert(Member member) {
		return session.insert("memberns.insert", member);
	}
	public int update(Member member) {
		return session.update("memberns.update", member);
	}
	public int delete(String id) {
		return session.update("memberns.delete", id);
	}
	public int getTotal() {
		return session.selectOne("memberns.getTotal");
	}
	public List<Member> list(int startRow, int ROW_PER_PAGE) {
		Map<String, Integer> map = new HashMap<String, Integer>();
		map.put("startRow", startRow);
		map.put("rowPerPage", ROW_PER_PAGE);
		return session.selectList("memberns.list",map);
	}
}