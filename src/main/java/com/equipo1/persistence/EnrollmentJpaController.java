/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.equipo1.persistence;

import com.equipo1.entities.Enrollment;   // Cambia Enrollment por la clase real
import com.equipo1.entities.Schedule;
import com.equipo1.entities.Student;
import java.time.LocalTime;
import java.util.Calendar;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import javax.persistence.Query;
import java.util.List;
import javax.persistence.NoResultException;
import javax.persistence.TypedQuery;

/**
 *
 * @author XPxTBxLLX
 */
public class EnrollmentJpaController {
        private EntityManagerFactory emf = EMFSingleton.getEMF();
    //private EntityManagerFactory emf = Persistence.createEntityManagerFactory("AccescomPU");
        
    public EntityManager getEntityManager() {
        return emf.createEntityManager();
}

    public void create(Enrollment entidad) throws Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            em.persist(entidad);
            em.getTransaction().commit();
        } finally {
            if (em != null) em.close();
        }
    }

    public void edit(Enrollment entidad) throws Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            em.merge(entidad);
            em.getTransaction().commit();
        } finally {
            if (em != null) em.close();
        }
    }

    public void destroy(Object id) throws Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Enrollment entidad = em.find(Enrollment.class, id);
            if (entidad != null) em.remove(entidad);
            em.getTransaction().commit();
        } finally {
            if (em != null) em.close();
        }
    }

    public Enrollment findEnrollment(Object id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Enrollment.class, id);
        } finally {
            em.close();
        }
    }
    
    public Enrollment findEnrollment(Student student, Schedule schedule){
        EntityManager em = getEntityManager();
        try{
            return em.createQuery(
                "SELECT e FROM Enrollment e " +
                "WHERE e.idStudent = :st AND e.idSchedule = :sc",
                Enrollment.class)
                .setParameter("st", student)
                .setParameter("sc", schedule)
                .getSingleResult();
        }catch(NoResultException e){
            return null;
        } finally{
            em.close();
        }
    }

    public List<Enrollment> findEnrollmentEntities() {
        return findEnrollmentEntities(true, -1, -1);
    }

    public List<Enrollment> findEnrollmentEntities(int maxResults, int firstResult) {
        return findEnrollmentEntities(false, maxResults, firstResult);
    }

    private List<Enrollment> findEnrollmentEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            String simpleName = Enrollment.class.getSimpleName();
            Query q = em.createQuery("SELECT e FROM " + simpleName + " e");
            if (!all) {
                q.setMaxResults(maxResults);
                q.setFirstResult(firstResult);
            }
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public int getEnrollmentCount() {
        EntityManager em = getEntityManager();
        try {
            String simpleName = Enrollment.class.getSimpleName();
            return ((Long) em.createQuery("SELECT COUNT(e) FROM " + simpleName + " e").getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public Enrollment findActiveEnrollment(Student student, String weekDay, LocalTime now) {
        EntityManager em = getEntityManager();
        try {
            TypedQuery<Enrollment> query = em.createQuery(
                "SELECT e FROM Enrollment e " +
                "WHERE e.idStudent = :st " +
                "AND e.idSchedule.idHorary.weekDay = :wd",
                Enrollment.class);
            query.setParameter("st", student);
            query.setParameter("wd", weekDay);
            List<Enrollment> list = query.getResultList();

            for (Enrollment e : list) {
                // Convertir java.util.Date a LocalTime usando Calendar
                Calendar calStart = Calendar.getInstance();
                calStart.setTime(e.getIdSchedule().getIdHorary().getStartTime());
                LocalTime start = LocalTime.of(
                    calStart.get(Calendar.HOUR_OF_DAY),
                    calStart.get(Calendar.MINUTE));

                Calendar calEnd = Calendar.getInstance();
                calEnd.setTime(e.getIdSchedule().getIdHorary().getEndTime());
                LocalTime end = LocalTime.of(
                    calEnd.get(Calendar.HOUR_OF_DAY),
                    calEnd.get(Calendar.MINUTE));

                // Clase activa: hora actual entre start y end
                if (!now.isBefore(start) && now.isBefore(end)) {
                    return e;
                }
            }
            return null;

        } catch (Exception e) {
            System.out.println("Error findActiveEnrollment: " + e.getMessage());
            return null;
        } finally {
            em.close();
        }
    }

    List<Enrollment> findEnrollmentByStudent(Integer idStudent) {
        EntityManager em = getEntityManager();
        try{
            TypedQuery<Enrollment> query =
                em.createQuery(
                    "SELECT e FROM Enrollment e " +
                    "JOIN FETCH e.idSchedule s " +
                    "JOIN FETCH s.idSubject " +
                    "JOIN FETCH s.idGroup " +
                    "JOIN FETCH s.idHorary " +
                    "WHERE e.idStudent.idStudent = :idStudent",
                    Enrollment.class
                );
            
            query.setParameter("idStudent", idStudent);
            
            return query.getResultList();
        }finally{
            em.close();
        }
    }
}
