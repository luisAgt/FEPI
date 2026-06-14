/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.equipo1.persistence;

import com.equipo1.entities.AcademicGroup;
import com.equipo1.entities.AccessSchool;
import com.equipo1.entities.Attendance;
import com.equipo1.entities.Book;
import com.equipo1.entities.Enrollment;
import com.equipo1.entities.Horary;
import com.equipo1.entities.LabMaterial;
import com.equipo1.entities.LoanBook;
import com.equipo1.entities.LoanMaterial;
import com.equipo1.entities.Professor;
import com.equipo1.entities.Schedule;
import com.equipo1.entities.Student;
import com.equipo1.entities.Subject;
import com.equipo1.entities.Users;
import java.sql.Date;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import javax.persistence.NoResultException;

/**
 *
 * @author XPxTBxLLX
 */
public class PersistenceController {
    
    UsersJpaController userJPA = new UsersJpaController();
    StudentJpaController studentJPA = new StudentJpaController();
    ProfessorJpaController profeJPA = new ProfessorJpaController();
    
    BookJpaController bookJPA = new BookJpaController();
    LoanBookJpaController loanBJPA = new LoanBookJpaController();
    
    LabMaterialJpaController materialJPA = new LabMaterialJpaController();
    LoanMaterialJpaController loanMJPA = new LoanMaterialJpaController();
    
    AccessSchoolJpaController accessJPA = new AccessSchoolJpaController();
    
    SubjectJpaController subjectJPA = new SubjectJpaController();
    ScheduleJpaController scheduleJPA = new ScheduleJpaController();
    AcademicGroupJpaController groupJPA = new AcademicGroupJpaController();
    EnrollmentJpaController enrollJPA = new EnrollmentJpaController();
    HoraryJpaController horaryJPA = new HoraryJpaController();
    
    AttendanceJpaController attenJPA = new AttendanceJpaController();
    
    /**
     * 
     * @param idUser
     * @return 
     **/
    public Users findUser(int idUser) {
        return userJPA.findUsers(idUser);
    }
    /**/

    /**
     * /
     * @param uname
     * @param pass
     * @return 
     */
    public Users ValidateUser(String uname, String pass) {
        
        if (uname == null || pass == null || uname.isEmpty() || pass.isEmpty()){
            return null;
        }
        List<Users> users = userJPA.findUsersEntities();
        
        for (Users user : users){
            if(user.getUsername().equals(uname) && user.getPassword().equals(pass)){
                return user;
            }
        }
        return null;
    }
  
    /**
     * @param idBook
     * @return 
     **/
    public Book findBook(int idBook) {
        return bookJPA.findBook(idBook);
    }
 
    /**
     * /
     * @return
     */
    public List<Book> getAvailableBooks() {
       //List<Book> books = bookJPA.findBookEntities();
       return bookJPA.findBookEntities();
       //return books.stream().filter(book -> book.getStock()>0).toList();
    }

    /**
     * /
     * @param loan
     * @throws java.lang.Exception
     */
    public void createLoanBook(LoanBook loan) throws Exception{
        loanBJPA.create(loan);
    }
    public void createMaterial(LabMaterial material) throws Exception {
        materialJPA.create(material);
    }
    /**
     * @param book
     * @throws java.lang.Exception 
     **/
    public void editBook(Book book) throws Exception {
        bookJPA.edit(book);

    }  
    

    /**
     * @param idMaterial
     * @return 
     **/
    public LabMaterial findMaterial(int idMaterial) {
        return materialJPA.findLabMaterial(idMaterial);
    }

    /**
     * /
     * @param material
     * @throws java.lang.Exception
     */
    public void editMaterial(LabMaterial material) throws Exception {
        materialJPA.edit(material);
    }
 
    /**
     * /
     * @param loan
     * @throws java.lang.Exception
     */
    public void createLoanMaterial(LoanMaterial loan) throws Exception {
        loanMJPA.create(loan);
    }

    /**
     * /
     * @return
     */
    public List<LabMaterial> getAvailableMaterials() {
        //List<LabMaterial> materials = materialJPA.findLabMaterialEntities();
        return materialJPA.findLabMaterialEntities();
        //return materials.stream().filter(material -> material.getStock()>0).toList();
    }

    public void createAccess(AccessSchool acc) throws Exception {
        accessJPA.create(acc);
    }

    public Users createUser(Users user) throws Exception {
        return         userJPA.create(user);
    }
    
    public void editUser(Users user) throws Exception {
        userJPA.edit(user);
    }
    // Método para insertar el libro en la base de datos
    public void createBook(Book book) throws Exception {
        bookJPA.create(book);
    }
    public void createStudent(Student student) throws Exception {
        studentJPA.create(student);
    }
    
    public Student findStudentByBoleta(String boleta){
        return studentJPA.findStudentByBoleta(boleta);
    }
    
    public AccessSchool findLastAccessByUser(int id){
        return accessJPA.findLastAccessByUser(id);
    }

    public Users findUserById(Integer idUser) {
        return userJPA.findUsersById(idUser);
    }

    public void createSubject(Subject subject) throws Exception {
        subjectJPA.create(subject);
    }

    public void createGroup(AcademicGroup group) throws Exception {
        groupJPA.create(group);
    }

    public Schedule findSchedule(AcademicGroup agroup, Horary horary, Subject subject) {
        return scheduleJPA.findSchedule(agroup, horary, subject);
    }

    public Enrollment findEnrollment(Student student, Schedule schedule) {
        return enrollJPA.findEnrollment(student, schedule);
    }

    public Horary findHorary(String weekDay, String startTime, String endTime) {
        return horaryJPA.findHorary(weekDay, startTime, endTime);
    }

    public void createSchedule(Schedule schedule) throws Exception {        
        scheduleJPA.create(schedule);
    }

    public void createEnrollment(Enrollment enroll) throws Exception {
        enrollJPA.create(enroll);
    }

    public AcademicGroup findAcademicGroup(String semester, String carrer, String aGroup) {
        return groupJPA.findAcademicGroup(semester, carrer, aGroup);
    }

    public Subject finSubjectByCode(String code) {
        return subjectJPA.findSubjectByCode(code);
    }

    public Enrollment findActiveEnrollment(Student student, String weekDay, LocalTime now) {
        return enrollJPA.findActiveEnrollment(student, weekDay, now);
    }

    public boolean attendanceExistsToday(Enrollment enrollment, LocalDate date) {
        return attenJPA.attendanceExistToday(enrollment, date);
    }

    public void createAttendance(Attendance att) throws Exception {
        attenJPA.create(att);
    }

    public List<Enrollment> findEnrollmentByStudent(Integer idStudent) {
        return enrollJPA.findEnrollmentByStudent(idStudent);
}

    public List<Attendance> findAttendanceByStudent(Student student) {
        return attenJPA.findAttendanceByStudent(student);
    }

    public List<Schedule> findScheduleByProfessor(Professor professor) {
        return scheduleJPA.findSchedulesByProfessor(professor);
    }

    public void updateEmail(Integer idUser, String newEmail) throws Exception{
        userJPA.updateEmail(idUser, newEmail);
    }

    public Professor findProfessorById(Integer idUser) {
        return profeJPA.findProfessor(idUser);
    }

    public void createProfessor(Professor professor)throws Exception {
        profeJPA.create(professor);
    }
    
    public List<LoanMaterial> findAllLoanMaterials(){
        return loanMJPA.findLoanMaterialEntities();
    }

    public List<LoanBook> findAllLoanBooks() {
        return loanBJPA.findLoanBookEntities();
    }
    
    public long countUsersByRole(String role) {
        return userJPA.countByRole(role);
    }
    
    public long countAttendanceToday()     { 
        return attenJPA.countAttendanceToday(); 
    }
    
    public long countAttendanceThisMonth() {
        return attenJPA.countAttendanceThisMonth(); 
    }
    
    public long countAttendanceThisYear()  { 
        return attenJPA.countAttendanceThisYear(); 
    }
    
    public long countActiveLoanBooks()     { return loanBJPA.countActiveLoans(); }
    public long countActiveLoanMaterials() { return loanMJPA.countActiveLoans(); }

    public List<Object[]> findMostRequestedBooks(int limit)     { return loanBJPA.findMostRequestedBooks(limit); }
    public List<Object[]> findMostRequestedMaterials(int limit) { return loanMJPA.findMostRequestedMaterials(limit); }
    
    public long countAccessToday() { 
        return accessJPA.countAccessToday(); 
    }

    public List<Object[]> countAccessByDate(LocalDate from, LocalDate to) { 
        return accessJPA.countAccessByDate(from, to); 
    }
    
    public List<LoanBook> findLoanBooksByBoleta(String boleta)     { return loanBJPA.findLoansByBoleta(boleta); }
    public List<LoanMaterial> findLoanMaterialsByBoleta(String boleta) { return loanMJPA.findLoansByBoleta(boleta); }

    public void updateLoanBookStatus(int id, String status) throws Exception     { loanBJPA.updateStatus(id, status); }
    public void updateLoanMaterialStatus(int id, String status) throws Exception { loanMJPA.updateStatus(id, status); }
}
