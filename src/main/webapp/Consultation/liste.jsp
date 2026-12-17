<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%!
    static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des consultations</title>
</head>
<body>
    <div class="container container-large">
        <h1>Liste des consultations</h1>
        <%
            if(request.getAttribute("consultations") == null || request.getAttribute("patients") == null || request.getAttribute("etablissements") == null || request.getAttribute("medecins") == null){
                response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=L");
                return;
            }
            List<Consultation> consultations = (List<Consultation>) request.getAttribute("consultations");

        %>
        
        <form action="<%= request.getContextPath() %>/Consultation/consultation" method="get">
            <input type="hidden" name="action" value="F">
            <div class="form-group">
                <label for="nom">Nom et Prenom du médecin</label>
                    <select id="medecin" name="medecin">
                    <option value="0">Sélectionnez</option>
                    <%
                    List<Medecin> medecins = (List<Medecin>) request.getAttribute("medecins");
                    if (medecins != null) {
                        for (Medecin m : medecins) {
                    %>
                        <option value="<%= m.getId() %>"><%= esc(m.getNom()) %> <%= esc(m.getPrenom()) %></option>
                    <%
                        }
                    }
                    %>
                </select>
            </div>
            <div class="form-group">
                <label for="nom">Nom et Prenom du patient</label>
                    <select id="patient" name="patient">
                    <option value="0">Sélectionnez</option>
                    <%
                    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
                    if (patients != null) {
                        for (Patient p : patients) {
                    %>
                        <option value="<%= p.getId() %>"><%= esc(p.getNom()) %> <%= esc(p.getPrenom()) %></option>
                    <%
                        }
                    }
                    %>
                </select>
            </div>
            <div class="form-group">
                <label for="etablissement">Etablissement</label>
                <select id="etablissement" name="etablissement">
                    <option value="0">Sélectionnez</option>
                    <%
                    List<Etablissement> etablissements = (List<Etablissement>) request.getAttribute("etablissements");
                    if (etablissements != null) {
                        for (Etablissement e : etablissements) {
                    %>
                        <option value="<%= e.getId() %>"><%= esc(e.getLibelle()) %></option>
                    <%
                        }
                    }
                    %>
                </select>
            </div>
            <div class="form-actions">
                <input type="submit" value="Filtrer">
            </div>
            <div class="link">
                <a href="<%= request.getContextPath() %>/Consultation/consultation?action=L">Réinitialiser</a>
            </div>
        </form>

        <% if (consultations == null || consultations.isEmpty()) { %>
            <p class="empty">Aucune consultation trouvée.</p>
        <% } else { %>
            <div class="table-wrap">
                <table class="table-consultation">
                    <thead>
                        <tr><th>Id</th><th>Date de la consultations</th><th>Etablissement</th><th>Nom et prenom du medecin</th><th>Nom et prenom du patient</th><th></th></tr>
                    </thead>
                    <tbody>
                    <% for (Consultation consultation : consultations) {
                    %>
                        <tr>
                            <td>
                                <strong><%= consultation.getId() %></strong>
                            </td>
                            <td>
                                <strong><%= consultation.getDate().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></strong>
                            </td>
                            <td>
                                <strong><%= esc(consultation.getEtablissement().getLibelle()) %></strong>
                            </td>
                            <td>
                                <strong><%= esc(consultation.getMedecin().getNom()) %> <%= esc(consultation.getMedecin().getPrenom()) %></strong>
                            </td>
                            <td>
                                <strong><%= esc(consultation.getPatient().getNom()) %> <%= esc(consultation.getPatient().getPrenom()) %></strong>
                            </td>
                            <td>
                                <a href="<%= request.getContextPath() %>/Consultation/consultation?action=D&id=<%= consultation.getId() %>">Voir</a>
                            </td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
        <div class="link">
            ajouter : <a href="<%= request.getContextPath() %>/Consultation/consultation?action=S">Formulaire</a>
        </div>
    </div>
</body>
</html>