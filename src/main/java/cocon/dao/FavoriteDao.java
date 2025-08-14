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

import cocon.model.Favorite;

public class FavoriteDao {
	// single ton
	private static FavoriteDao instance = new FavoriteDao();
	private FavoriteDao() {}
	public static FavoriteDao getInstance() {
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
    public Favorite select(Favorite favorite) {
        return session.selectOne("favoritens.select", favorite);
    }
    public int insert(Favorite favorite) {
        return session.insert("favoritens.insert", favorite);
    }
    public int update(Favorite favorite) {
        return session.insert("favoritens.updateInsteadOfInsert", favorite);
    }
	public int delete(Favorite favorite) {
		return session.update("favoritens.delete", favorite);
	}
	public int getTotal(Favorite favorite) {
		return session.selectOne("favoritens.getTotal", favorite);
	}
	public List<Favorite> list(int pastRow, int ROW_PER_PAGE, int memid) {
		Map<String, Integer> map = new HashMap<String, Integer>();
		map.put("pastRow", pastRow);
		map.put("rowPerPage", ROW_PER_PAGE);
		map.put("memid", memid);
		return session.selectList("favoritens.list",map);
	}
}