package cocon.model;
import java.sql.Date;
public class Project {  // DTO(Data Transfer Object)
    private Integer  projno;
    private Integer  memid;
    private Integer  prodno;
    private String  revcon;
    private String  req_stts;
    private Date    req_st_dt;
    private Date    req_end_dt;
    private String  dev_stts;
    private Date    dev_st_dt;
    private Date    dev_end_dt;
    private Date    stdate;
    private Date    enddate;
    private String  status;
    public Integer getProjno() {
        return projno;
    }
    public void setProjno(Integer projno) {
        this.projno = projno;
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
    public String getRevcon() {
        return revcon;
    }
    public void setRevcon(String revcon) {
        this.revcon = revcon;
    }
    public String getReq_stts() {
        return req_stts;
    }
    public void setReq_stts(String req_stts) {
        this.req_stts = req_stts;
    }
    public Date getReq_st_dt() {
        return req_st_dt;
    }
    public void setReq_st_dt(Date req_st_dt) {
        this.req_st_dt = req_st_dt;
    }
    public Date getReq_end_dt() {
        return req_end_dt;
    }
    public void setReq_end_dt(Date req_end_dt) {
        this.req_end_dt = req_end_dt;
    }
    public String getDev_stts() {
        return dev_stts;
    }
    public void setDev_stts(String dev_stts) {
        this.dev_stts = dev_stts;
    }
    public Date getDev_st_dt() {
        return dev_st_dt;
    }
    public void setDev_st_dt(Date dev_st_dt) {
        this.dev_st_dt = dev_st_dt;
    }
    public Date getDev_end_dt() {
        return dev_end_dt;
    }
    public void setDev_end_dt(Date dev_end_dt) {
        this.dev_end_dt = dev_end_dt;
    }
    public Date getStdate() {
        return stdate;
    }
    public void setStdate(Date stdate) {
        this.stdate = stdate;
    }
    public Date getEnddate() {
        return enddate;
    }
    public void setEnddate(Date enddate) {
        this.enddate = enddate;
    }
    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }
}