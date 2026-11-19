package Servlet;

import modele.Patient;
import java.time.LocalDate;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class PatientServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String prenom = req.getParameter("prenom");
        char sexe = req.getParameter("sexe").charAt(0);
        LocalDate dateNaissance = LocalDate.parse(req.getParameter("dateNaissance"));
        String lieuNaissance = req.getParameter("lieuNaissance");
        int numeroTelephone = Integer.parseInt(req.getParameter("telephone"));
        long cin = Long.parseLong(req.getParameter("cin"));
        String adresse = req.getParameter("adresse");

        Patient patient = new Patient(nom, prenom, sexe, dateNaissance, lieuNaissance       , numeroTelephone, cin, adresse);
        try {
            patient.save();
        } catch (Exception e) {
            throw new ServletException("Erreur lors de l'enregistrement du patient", e);
        }
        res.sendRedirect("patient");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
    throws ServletException, IOException {
        try {
            req.setAttribute("patients", Patient.select());
            req.getRequestDispatcher("liste.jsp").forward(req, res);
        } catch (Exception e) {
            throw new ServletException("Erreur lors de la récupération des patients", e);
        }
    }
}
