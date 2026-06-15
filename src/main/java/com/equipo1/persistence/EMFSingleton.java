/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.equipo1.persistence;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
/**
 *
 * @author XPxTBxLLX
 */
public class EMFSingleton {

    private static final EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("AccescomPU");

    public static EntityManagerFactory getEMF() {
        return emf;
    }

    // Llamar solo al apagar el servidor
    public static void close() {
        if (emf != null && emf.isOpen()) emf.close();
    }
}
