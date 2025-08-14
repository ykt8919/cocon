package cocon.dao;

import java.io.IOException;
import java.io.Reader;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.ibatis.io.Resources;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;
import org.apache.ibatis.session.SqlSessionFactoryBuilder;

import cocon.model.Product;
import cocon.model.Review;
import cocon.model.Review;

public class ReviewDao {
	private static ReviewDao instance = new ReviewDao();
	private ReviewDao() {}
	public static ReviewDao getInstance() {
		return instance;		
	}
	private static SqlSession session;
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
	public Review select(int revno) {
        return (Review) session.selectOne("reviewns.select", revno);
    }
	public int insert(Review review) {
		return session.insert("reviewns.insert", review);
	}
	public int update(Review review) {
		return session.update("reviewns.update", review);
	}
	public int delete(int revno) {
		return session.update("reviewns.delete", revno);
	}
	public int getTotal() {
		return (int) session.selectOne("reviewns.getTotal");
	}
	
	public List<Review> list() {
		return session.selectList("reviewns.list");
	}
	
}
