package cocon.model;
import java.sql.Date;
import java.sql.Timestamp;
public class Chatmsg {  // DTO(Data Transfer Object)
    private Integer msgno;
    private Integer sender_id;
    private Integer receiver_id;
    private String message;
    private Timestamp sent_time;
    private Timestamp read_time;
    private Date   deldate;
    private String del;
    public Integer getMsgno() {
        return msgno;
    }
    public void setMsgno(Integer msgno) {
        this.msgno = msgno;
    }
    public Integer getSender_id() {
        return sender_id;
    }
    public void setSender_id(Integer sender_id) {
        this.sender_id = sender_id;
    }
    public Integer getReceiver_id() {
        return receiver_id;
    }
    public void setReceiver_id(Integer receiver_id) {
        this.receiver_id = receiver_id;
    }
    public String getMessage() {
        return message;
    }
    public void setMessage(String message) {
        this.message = message;
    }
    public Timestamp getSent_time() {
        return sent_time;
    }
    public void setSent_time(Timestamp sent_time) {
        this.sent_time = sent_time;
    }
    public Timestamp getRead_time() {
        return read_time;
    }
    public void setRead_time(Timestamp read_time) {
        this.read_time = read_time;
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