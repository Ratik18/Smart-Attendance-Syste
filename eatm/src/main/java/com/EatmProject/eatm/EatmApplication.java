package com.EatmProject.eatm;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.time.LocalDate;
import java.time.LocalTime;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.repository.cdi.Eager;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@SpringBootApplication
@Controller
public class EatmApplication {

   public static void main(String[] args) {
      SpringApplication.run(EatmApplication.class, args);
   }

   @Autowired
   JdbcTemplate jdbc;

   @Autowired
   private MailService mailService;

   @GetMapping("/home")
   public String home() {
      return "home";
   }

   @GetMapping("/studentLogin")
   public String studentLogin() {
      return "studentLogin";
   }

   @GetMapping("/studentRegister")
   public String studentRegister() {
      return "studentRegister";
   }

   @GetMapping("/teacherLogin")
   public String teacherLogin() {
      return "teacherLogin";
   }

   @GetMapping("/teacherRegister")
   public String teacherRegister() {
      return "teacherRegister";
   }

   @GetMapping("/giveAttendance")
   public String giveAttendance() {
      return "giveAttendance";
   }

   @GetMapping("/studentDashboard")
   public String studentDashboard(Model model) {
      return "studentDashboard";
   }

   @GetMapping("/teacherDashboard")
   public String teacherDashboard(Model model) {
      return "teacherDashboard";
   }

   @PostMapping("/studentRegister")
   public String studentRegister(@RequestParam("name") String name, @RequestParam("regd") String regd,
         @RequestParam("email") String email, @RequestParam("mobile") String mobile,
         @RequestParam("password") String password, @RequestParam("gender") String gender,
         @RequestParam("dept") String dept, @RequestParam("sem") String sem, Model model) {

      jdbc.execute(
            "insert into temp_student(name,regd,email,mobile,password,gender,dept,sem) values('" + name + "','" + regd
                  + "','" + email + "','" + mobile + "','" + password + "','" + gender + "','" + dept + "','" + sem
                  + "')");

      model.addAttribute("result", "successfully sent wait for approval");
      return "studentRegister";
   }

   @PostMapping("/teacherRegister")
   public String teacherRegister(@RequestParam("name") String name, @RequestParam("teacher_id") String teacher_id,
         @RequestParam("email") String email, @RequestParam("mobile") String mobile,
         @RequestParam("password") String password,
         @RequestParam("gender") String gender, @RequestParam("dept") String dept, @RequestParam("sub") String sub,
         Model model) {

      jdbc.execute("insert into temp_teacher(name,teacher_id,email,mobile,password,gender,dept,sub) values('" + name
            + "','"
            + teacher_id
            + "','" + email + "','" + mobile + "','" + password + "','" + gender + "','" + dept + "','" + sub + "')");

      model.addAttribute("result", "successfully sent wait for approval");

      return "teacherRegister";
   }

   @GetMapping("/adminLogin")
   public String adminLogin() {
      return "adminLogin";
   }

   @PostMapping("/adminLogin")
   public String adminLogin(@RequestParam("name") String name, @RequestParam("pass") String password, Model model) {
      List<String> li = jdbc.query("select * from admin where name='" + name + "' and password='" + password + "'",
            new RowMapper<String>() {
               public String mapRow(ResultSet rs, int rowNum) throws SQLException {
                  return rs.getString(1);
               }
            });

      if (li.isEmpty()) {
         model.addAttribute("msg", "invalid Name or Password");
         return "adminLogin";
      } else {
         return "adminDashboard";
      }

   }

   @GetMapping("/getNewTeacher")
   public String getNewTeacher(Model model) {

      String sql = "select * from temp_teacher";
      List<Map<String, Object>> teachers = jdbc.queryForList(sql);
      model.addAttribute("teachers", teachers);

      return "adminDashboard";
   }

   @PostMapping("/allowTeacher")
   public String allowTeacher(@RequestParam("email") String email, @RequestParam("slno") String slno, Model model) {

      ArrayList<String> arr = new ArrayList<>();

      List<String> li = jdbc.query("select * from temp_teacher where email='" + email + "' and slno='" + slno + "' ",
            new RowMapper<String>() {
               public String mapRow(ResultSet rs, int rowNum) throws SQLException {

                  arr.add(rs.getString(2));
                  arr.add(rs.getString(3));
                  arr.add(rs.getString(4));
                  arr.add(rs.getString(5));
                  arr.add(rs.getString(6));
                  arr.add(rs.getString(7));
                  arr.add(rs.getString(8));
                  arr.add(rs.getString(9));

                  return "";
               }
            });
      System.out.println(arr + "hello arr");

      jdbc.execute("insert into eatm_teacher(name,teacher_id,email,mobile,password,gender,dept,sub) values('"
            + arr.get(0) + "','"
            + arr.get(1) + "','" + arr.get(2) + "','" + arr.get(3) + "','" + arr.get(4) + "','" + arr.get(5) + "','"
            + arr.get(6)
            + "','" + arr.get(7) + "')");

      String sql1 = "delete from temp_teacher where email=? and slno=?";
      jdbc.update(sql1, email, slno);

      String sql = "select * from temp_teacher";
      List<Map<String, Object>> teachers = jdbc.queryForList(sql);
      model.addAttribute("teachers", teachers);

      // sending mail
      mailService.sendMail("Your registration has been accepted, you can login now", email);

      return "adminDashboard";
   }

   @PostMapping("/deleteTeacher")
   public String deleteTeacher(@RequestParam("email") String email, Model model) {

      String sql1 = "delete from temp_teacher where email=?";
      jdbc.update(sql1, email);

      String sql = "select * from temp_teacher";
      List<Map<String, Object>> teachers = jdbc.queryForList(sql);
      model.addAttribute("teachers", teachers);

      return "adminDashboard";
   }

   @GetMapping("/getNewStudent")
   public String getNewStudent(Model model) {

      String sql = "select * from temp_student";
      List<Map<String, Object>> students = jdbc.queryForList(sql);
      model.addAttribute("students", students);

      return "adminDashboard";
   }

   @PostMapping("/allowStudent")
   public String allowStudent(@RequestParam("email") String email, Model model) {

      ArrayList<String> arr = new ArrayList<>();

      List<String> li = jdbc.query("select * from temp_student where email='" + email + "' ",
            new RowMapper<String>() {
               public String mapRow(ResultSet rs, int rowNum) throws SQLException {

                  arr.add(rs.getString(2));
                  arr.add(rs.getString(3));
                  arr.add(rs.getString(4));
                  arr.add(rs.getString(5));
                  arr.add(rs.getString(6));
                  arr.add(rs.getString(7));
                  arr.add(rs.getString(8));

                  return "";
               }
            });

      jdbc.execute("insert into eatm_student(name,regd,email,mobile,password,gender,dept) values('" + arr.get(0) + "','"
            + arr.get(1) + "','" + arr.get(2) + "','" + arr.get(3) + "','" + arr.get(4) + "','" + arr.get(5) + "','"
            + arr.get(6) + "')");

      System.out.println("hello");

      String sql1 = "delete from temp_student where email=?";
      jdbc.update(sql1, email);

      String sql = "select * from temp_student";
      List<Map<String, Object>> students = jdbc.queryForList(sql);
      model.addAttribute("students", students);

      // sending mail
      mailService.sendMail("Your registration has been accepted, you can login now", email);

      return "adminDashboard";
   }

   @PostMapping("/deleteStudent")
   public String deleteStudent(@RequestParam("email") String email, Model model) {

      String sql1 = "delete from temp_student where email=?";
      jdbc.update(sql1, email);

      String sql = "select * from temp_student";
      List<Map<String, Object>> students = jdbc.queryForList(sql);
      model.addAttribute("students", students);

      return "adminDashboard";
   }

   @PostMapping("/studentLogin")
   public String studentLogin(@RequestParam("regd") String regd, @RequestParam("pass") String pass, Model model,
         HttpSession session) {

      ArrayList<String> arr = new ArrayList<>();

      List<String> li = jdbc.query("select * from eatm_student where regd='" + regd + "' ",
            new RowMapper<String>() {
               public String mapRow(ResultSet rs, int rowNum) throws SQLException {
                  arr.add(rs.getString(1));
                  arr.add(rs.getString(2));
                  arr.add(rs.getString(3));
                  arr.add(rs.getString(4));
                  arr.add(rs.getString(5));
                  arr.add(rs.getString(6));
                  arr.add(rs.getString(7));
                  arr.add(rs.getString(8));
                  arr.add(rs.getString(9));

                  return "";
               }
            });
      // System.out.println(arr.get(0) + arr.get(1) + arr.get(3) + arr.get(4) +
      // arr.get(5) + arr.get(6) + arr
      // .get(7));

      try {

         String sql = " select * from eatm_student where regd='" + regd + "' ";
         List<Map<String, Object>> students = jdbc.queryForList(sql);

         boolean b = pass.equals(arr.get(5));

         if (b) {
            // model.addAttribute("students", students);
            session.setAttribute("students", students);
            session.setAttribute("name", arr.get(1));
            session.setAttribute("regd", arr.get(2));
            session.setAttribute("dept", arr.get(7));
            session.setAttribute("sem", arr.get(8));

            return "studentDashboard";

         } else {
            model.addAttribute("msg", "Regd no or pass not matched");
            return "studentLogin";
         }
      } catch (Exception e) {
         model.addAttribute("msg", "Not accepted yet");
         return "studentLogin";

      }

   }

   @GetMapping("/eatmTeacher")
   public String eatmTeacher(Model model) {

      String sql = "select * from eatm_teacher";
      List<Map<String, Object>> teachers = jdbc.queryForList(sql);
      model.addAttribute("teachers", teachers);

      return "adminDashboardTeacher";
   }

   @GetMapping("/eatmStudent")
   public String eatmStudent(Model model) {

      String sql = "select * from eatm_student";
      List<Map<String, Object>> students = jdbc.queryForList(sql);
      model.addAttribute("students", students);

      return "adminDashboardStudent";
   }

   @GetMapping("/adminDashboard")
   public String adminDashboard() {
      return "adminDashboard";
   }

   @PostMapping("/deleteEatmStudent")
   public String deleteEatmStudent(@RequestParam("email") String email, Model model) {

      String sql1 = "delete from eatm_student where email=?";
      jdbc.update(sql1, email);

      String sql = "select * from eatm_student";
      List<Map<String, Object>> students = jdbc.queryForList(sql);
      model.addAttribute("students", students);

      return "adminDashboardStudent";
   }

   @PostMapping("/deleteEatmTeacher")
   public String deleteEatmTeacher(@RequestParam("email") String email, Model model) {

      String sql1 = "delete from eatm_teacher where email=?";
      jdbc.update(sql1, email);

      String sql = "select * from eatm_teacher";
      List<Map<String, Object>> teachers = jdbc.queryForList(sql);
      model.addAttribute("teachers", teachers);

      return "adminDashboardTeacher";
   }

   @PostMapping("/teacherLogin")
   public String teacherLogin(@RequestParam("email") String email, @RequestParam("pass") String pass, Model model,
         HttpSession session) {

      ArrayList<String> arr = new ArrayList<>();

      List<String> li = jdbc.query("select * from eatm_teacher where email='" + email + "' ",
            new RowMapper<String>() {
               public String mapRow(ResultSet rs, int rowNum) throws SQLException {
                  arr.add(rs.getString(1));
                  arr.add(rs.getString(2));
                  arr.add(rs.getString(3));
                  arr.add(rs.getString(4));
                  arr.add(rs.getString(5));
                  arr.add(rs.getString(6));
                  arr.add(rs.getString(7));
                  arr.add(rs.getString(8));
                  arr.add(rs.getString(9));

                  return "";
               }
            });
      try {
         String sql = " select * from eatm_teacher where email='" + email + "' ";
         List<Map<String, Object>> teacher = jdbc.queryForList(sql);

         boolean b = pass.equals(arr.get(5));

         if (b) {
            // model.addAttribute("students", students);
            session.setAttribute("teacher", teacher);
            session.setAttribute("name", arr.get(1));
            session.setAttribute("teacher_id", arr.get(2));
            session.setAttribute("dept", arr.get(7));

            return "teacherDashboard";

         } else {
            model.addAttribute("msg", "Regd no or pass not matched");
            return "teacherLogin";
         }

      } catch (Exception e) {
         model.addAttribute("msg", "something went wrong");
         return "teacherLogin";

      }

   }

   @PostMapping("/startAttendance")
   public String startAttendance(@RequestParam("slno") String slno, @RequestParam("name") String name,
         @RequestParam("sub") String sub,
         @RequestParam("sem") String sem, @RequestParam("period") String period, Model model) {

      jdbc.execute(
            "create table temp_" + slno
                  + "(slno varchar(20),name varchar(50),sub varchar(40),sem varchar(30),period varchar(30))");

      jdbc.execute("insert into temp_" + slno + " values('" + slno + "','" + name + "','" + sub + "','" + sem + "','"
            + period + "')");

      jdbc.execute("create table temp_2" + slno
            + "(slno varchar(20),teacher varchar(50),sub varchar(40),sem varchar(20),period varchar(20),dept varchar(20),student varchar(50),regd varchar(30),date varchar(20),time varchar(20))");

      model.addAttribute("slno", slno);
      return "startAttendance";
   }

   @GetMapping("/date")
   public void date() {
      LocalDate dt = LocalDate.now();
      LocalTime tm = LocalTime.now();
      String sdt = dt.toString();
      System.out.println(sdt + "hello");
      String stm = tm.toString();
      System.out.println(stm + "byby");
      System.out.println(dt + " :" + tm);

   }

   @PostMapping("/giveAttendancepage")
   public String giveAttendancePage(@RequestParam("slno") String slno, @RequestParam("name") String name,
         @RequestParam("regd") String regd, @RequestParam("dept") String dept, Model model) {

      try {
         LocalDate dt = LocalDate.now();
         LocalTime tm = LocalTime.now();
         String sdt = dt.toString();
         String stm = tm.toString();

         ArrayList<String> arr = new ArrayList<>();

         List<String> li = jdbc.query("select * from temp_" + slno + "  ",
               new RowMapper<String>() {
                  public String mapRow(ResultSet rs, int rowNum) throws SQLException {
                     arr.add(rs.getString(1));// slno
                     arr.add(rs.getString(2));// name
                     arr.add(rs.getString(3));// sub
                     arr.add(rs.getString(4));// sem
                     arr.add(rs.getString(5));// period

                     return "";
                  }
               });
         model.addAttribute("slno", arr.get(0));
         model.addAttribute("Tname", arr.get(1));
         model.addAttribute("sub", arr.get(2));
         model.addAttribute("sem", arr.get(3));
         model.addAttribute("period", arr.get(4));
         model.addAttribute("dept", dept);
         model.addAttribute("Sname", name);
         model.addAttribute("regd", regd);
         model.addAttribute("date", sdt);
         model.addAttribute("time", stm);

      } catch (Exception e) {
         model.addAttribute("msg", "ask teacher to start attendance sheet");
         return "giveAttendance";
      }

      return "giveAttendance";
   }

   @PostMapping("/giveAttendance")
   public String giveAttendance(@RequestParam("slno") String slno, @RequestParam("Tname") String Tname,
         @RequestParam("sub") String sub, @RequestParam("sem") String sem, @RequestParam("period") String period,
         @RequestParam("dept") String dept,
         @RequestParam("Sname") String name,
         @RequestParam("regd") String regd, @RequestParam("date") String date, @RequestParam("time") String time,
         Model model) {

      try {

         model.addAttribute("slno", slno);
         model.addAttribute("Tname", Tname);
         model.addAttribute("sub", sub);
         model.addAttribute("sem", sem);
         model.addAttribute("period", period);
         model.addAttribute("dept", dept);
         model.addAttribute("Sname", name);
         model.addAttribute("regd", regd);
         model.addAttribute("date", date);
         model.addAttribute("time", time);

         jdbc.execute("insert into temp_2" + slno + " values('" + slno + "','" +
               Tname + "','" + sub
               + "','" + sem + "','" + period + "','" + dept + "','" + name +
               "','" + regd + "','" + date + "','"
               + time + "') ");

         model.addAttribute("msg", "Gave attendacne successfully");

      } catch (Exception e) {
         model.addAttribute("msg", "you are late to give attendance");
         return "giveAttendance";
      }

      return "giveAttendance";
   }

   @GetMapping("/getCurrentAttendance")
   public String getCurrentAttendance(@RequestParam("slno") String slno, Model model) {

      try {
         String sql = " select * from temp_2" + slno + " ";
         List<Map<String, Object>> studentAttendence = jdbc.queryForList(sql);
         model.addAttribute("studentAttendance", studentAttendence);
         System.out.println(studentAttendence);

         model.addAttribute("slno", slno);

      } catch (Exception e) {
         model.addAttribute("msg", "something went wrong");
      }

      return "startAttendance";
   }

   @PostMapping("/submitAttendance")
   public String submitAttendance(@RequestParam("slno") String slno, Model model) {

      jdbc.execute("insert into eatm_attendance select * from temp_2" + slno + " ");
      jdbc.execute("drop table temp_" + slno + "");
      jdbc.execute("drop table temp_2" + slno + "");

      model.addAttribute("msg", "sent successfully");

      return "startAttendance";
   }

   @GetMapping("/logout")
   public String logout(HttpServletRequest request) {
      HttpSession session = request.getSession(false);
      if (session != null) {
         session.invalidate();
      }

      return "home";
   }

   @GetMapping("/checkAttendance/{regd}")
   public String checkAttendance(@PathVariable String regd, Model model) {

      ArrayList<String> ar = new ArrayList<>();

      List<String> li = jdbc.query("select sem from eatm_student where regd='" + regd + "'", new RowMapper<String>() {
         public String mapRow(ResultSet rs, int rowNum) throws SQLException {
            ar.add(rs.getString(1));
            return "";
         }
      });
      model.addAttribute("sem", ar.get(0));
      model.addAttribute("regd", regd);

      return "checkAttendance";
   }

   @PostMapping("/getMyAttendance")
   public String getMyAttendance(@RequestParam("regd") String regd, @RequestParam("sem") String sem,
         @RequestParam("sub") String sub, Model model) {

      String sql = "select * from eatm_attendance where sem='" + sem + "' and regd='" + regd + "' and sub='" + sub
            + "'";

      List<Map<String, Object>> li = jdbc.queryForList(sql);

      model.addAttribute("li", li);
      return "checkAttendance";
   }

   @GetMapping("/getStudentAttendance_Teacher")
   public String getStudentAttendance_Teacher() {
      System.out.println("teacher get");
      return "getStudentAttendance_Teacher";
   }

   @PostMapping("/getStudentAttendance_Teacher")
   public String getStudentAttendance_Teacher(@RequestParam("regd") String regd, @RequestParam("sem") String sem,
         @RequestParam("subject") String subject, Model model) {

      String sql = "select * from eatm_Attendance where regd='" + regd + "' and sem='" + sem + "' and sub='" + subject
            + "'";

      List<Map<String, Object>> list = jdbc.queryForList(sql);
      model.addAttribute("list", list);

      ArrayList<String> arr = new ArrayList<>();
      arr.add("Name");
      arr.add("Regd");
      arr.add("Subject");
      arr.add("Period");
      arr.add("Date");
      arr.add("Teacher");

      model.addAttribute("arr", arr);

      return "getStudentAttendance_Teacher";
   }

   @GetMapping("/getStudentAttendance_Admin")
   public String getStudentAttendance_Admin() {

      return "getStudentAttendance_Admin";
   }

   @PostMapping("/getStudentAttendance_Admin")
   public String getStudentAttendance_Admin(@RequestParam("regd") String regd, @RequestParam("sem") String sem,
         @RequestParam("subject") String subject, Model model) {

      String sql = "select * from eatm_Attendance where regd='" + regd + "' and sem='" + sem + "' and sub='" + subject
            + "'";

      List<Map<String, Object>> list = jdbc.queryForList(sql);
      model.addAttribute("list", list);

      ArrayList<String> arr = new ArrayList<>();
      arr.add("Name");
      arr.add("Regd");
      arr.add("Subject");
      arr.add("Period");
      arr.add("Date");
      arr.add("Teacher");

      model.addAttribute("arr", arr);

      return "getStudentAttendance_Admin";
   }

   @GetMapping("/getAllStudentAttendance_Admin")
   public String getAllStudentAttendance_Admin() {

      return "getAllStudentAttendance_Admin";
   }

   @PostMapping("/getAllStudentAttendance_Admin")
   public String getAllStudentAttendance_Admin(@RequestParam("date") String date, @RequestParam("sem") String sem,
         @RequestParam("period") String period, Model model) {

      String sql = "select * from eatm_Attendance where date='" + date + "' and sem='" + sem + "' and period='" + period
            + "'";

      List<Map<String, Object>> list = jdbc.queryForList(sql);
      model.addAttribute("list", list);

      ArrayList<String> arr = new ArrayList<>();
      arr.add("Name");
      arr.add("Regd");
      arr.add("Subject");
      arr.add("Period");
      arr.add("Date");
      arr.add("Teacher");

      model.addAttribute("arr", arr);
      System.out.println("admin post");
      return "getAllStudentAttendance_Admin";
   }

   @GetMapping("/forgetPassword")
   public String forgetPassword() {

      return "forgetPassword";
   }

   @PostMapping("/forgetPassword")
   public String forgetPassword(@RequestParam("email") String email, Model model) {

      String sql = "select password from eatm_student where email='" + email + "'";

      ArrayList<String> arr = new ArrayList<>();

      List<String> li = jdbc.query(sql, new RowMapper<String>() {
         public String mapRow(ResultSet rs, int rowNum) throws SQLException {
            arr.add(rs.getString(1));

            return "";
         }
      });

      if (li.isEmpty()) {

         model.addAttribute("msg", "emial not matched");
         return "/forgetPassword";
      } else {

         mailService.sendMail("Your Password is:" + arr.get(0), email);

         return "/home";
      }

   }

}
