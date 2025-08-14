package cocon.model;
import java.sql.Date;
public class Product {  // DTO(Data Transfer Object)
    private Integer prodno;
    private Integer memid;
    private String field;
    private String title;
    private String skills;
    private Integer exper;
    private String prodintro;
    private String price;
    private Date regdate;
    private Date deldate;
    private String del;
    private Integer readcount;
    private String nname;  //  Table join용
    private Integer favid;
    private String favdel;
    
    
    
    public String getFavdel() {
        return favdel;
    }
    public void setFavdel(String favdel) {
        this.favdel = favdel;
    }
    public Integer getFavid() {
        return favid;
    }
    public void setFavid(Integer favid) {
        this.favid = favid;
    }
    public Integer getProdno() {
        return prodno;
    }
    public void setProdno(Integer prodno) {
        this.prodno = prodno;
    }
    public Integer getMemid() {
        return memid;
    }
    public void setMemid(Integer memid) {
        this.memid = memid;
    }
    public String getField() {
        return field;
    }
    public void setField(String field) {
        this.field = field;
    }
    public String getTitle() {
        return title;
    }
    public void setTitle(String title) {
        this.title = title;
    }
    public String getSkills() {
        return skills;
    }
    public void setSkills(String skills) {
        this.skills = skills;
    }
    public Integer getExper() {
        return exper;
    }
    public void setExper(Integer exper) {
        this.exper = exper;
    }
    public String getProdintro() {
        return prodintro;
    }
    public void setProdintro(String prodintro) {
        this.prodintro = prodintro;
    }
    public String getPrice() {
        return price;
    }
    public void setPrice(String price) {
        this.price = price;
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
    public Integer getReadcount() {
        return readcount;
    }
    public void setReadcount(Integer readcount) {
        this.readcount = readcount;
    }
   public String getNname() {
        return nname;
    }
    public void setNname(String nname) {
        this.nname = nname;
    }
}