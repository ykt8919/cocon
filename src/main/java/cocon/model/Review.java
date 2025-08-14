package cocon.model;
import java.sql.Date;

public class Review {
    private Integer revno;
    private Integer projno;
    private String revcon;
    private Date regdate;
    private Date deldate;
    private String del;
    // 이 밑은 조인테이블..
    private String title; 
    private String nname;
    private Integer period;
    
    
    public String getNname() {
        return nname;
    }
    public void setNname(String nname) {
        this.nname = nname;
    }
    public Integer getPeriod() {
        return period;
    }
    public void setPeriod(Integer period) {
        this.period = period;
    }

    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public Integer getRevno() {
        return revno;
    }
    public void setRevno(Integer revno) {
        this.revno = revno;
    }
    public Integer getProjno() {
        return projno;
    }
    public void setProjno(Integer projno) {
        this.projno = projno;
    }
    public String getRevcon() {
        return revcon;
    }
    public void setRevcon(String revcon) {
        this.revcon = revcon;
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
