package cocon.model;
import java.sql.Date;
public class Member {  // DTO(Data Transfer Object)
    private Integer memid;
    private String email;
    private String password;
    private String nname;
    private String developer_f;
    private String intro;
    private Date regdate;
    private Date deldate;
    private String del;
    private String profile_image_url;
    private Integer exper;

    public Integer getMemid() {
        return memid;
    }
    public void setMemid(Integer memid) {
        this.memid = memid;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getNname() {
        return nname;
    }
    public void setNname(String nname) {
        this.nname = nname;
    }
    public String getDeveloper_f() {
        return developer_f;
    }
    public void setDeveloper_f(String developer_f) {
        this.developer_f = developer_f;
    }
    public String getIntro() {
        return intro;
    }
    public void setIntro(String intro) {
        this.intro = intro;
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
    public String getProfile_image_url() {
        return profile_image_url;
    }
    public void setProfile_image_url(String profile_image_url) {
        this.profile_image_url = profile_image_url;
    }
    public Integer getExper() {
        return exper;
    }
    public void setExper(Integer exper) {
        this.exper = exper;
    }
    
}