package cocon.model;
import java.sql.Date;
public class Favorite {  // DTO(Data Transfer Object)
    private Integer favno;
    private Integer memid;
    private Integer prodno;
    private Date    regdate;
    private Date    deldate;
    private String  del;
    public Integer getFavno() {
        return favno;
    }
    public void setFavno(Integer favno) {
        this.favno = favno;
    }
    public Integer getMemid() {
        return memid;
    }
    public void setMemid(Integer memid) {
        this.memid = memid;
    }
    public Integer getProdno() {
        return prodno;
    }
    public void setProdno(Integer prodno) {
        this.prodno = prodno;
    }
    public Date getRegdate() {
        return regdate;
    }
    public void setRegdate(Date regdate) {
        this.regdate = regdate;
    }
    public Date getDeldate() {
        return deldate;
    }
    public void setDeldate(Date deldate) {
        this.deldate = deldate;
    }
    public String getDel() {
        return del;
    }
    public void setDel(String del) {
        this.del = del;
    }
    
}