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
    <title>Formulaire de Consultation</title>
</head>
<body>
    <div class="container">
        <h1>ETU004763</h1>
        <h1>Formulaire de consultation</h1>
        
        <form action="<%= request.getContextPath() %>/Consultation/consultation" method="post">
            
            <%
                if(request.getAttribute("medecins") == null || request.getAttribute("patients") == null || request.getAttribute("etablissements") == null){
                    response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=S");
                }
            %>
            <div class="form-group">
                <label for="medecin">Medecin</label>
                <select id="medecin" name="medecin" required>
                    <option value="">Sélectionnez</option>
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
                <label for="patient">Patient</label>
                <select id="patient" name="patient" required>
                    <option value="">Sélectionnez</option>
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
                <select id="etablissement" name="etablissement" required>
                    <option value="">Sélectionnez</option>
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

            <div class="form-group">
                <label for="dateConsultation">Date de consultation</label>
                <input type="date" id="dateConsultation" name="dateConsultation" required>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="poids">Poids</label>
                    <input type="number" id="poids" name="poids" step="any" required>
                </div>
                <div class="form-group">
                    <label for="temperature">Temperature</label>
                    <input type="number" id="temperature" name="temperature" step="any" required>
                </div>
                <div class="form-group">
                    <label for="BPM">Battement par minutes</label>
                    <input type="number" id="BPM" name="BPM" required>
                </div>
                <div class="form-group">
                    <label for="tensionSystolique">Tension systolique</label>
                    <input type="number" id="tensionSystolique" name="tensionSystolique" required>
                </div>
                <div class="form-group">
                    <label for="tensionDiastolique">Tension diastolique</label>
                    <input type="number" id="tensionDiastolique" name="tensionDiastolique" required>
                </div>
            </div>

            <div class="form-group">
                <label for="symptome">Symptomes décrits par le patient</label>
                <textarea name="symptome" id="symptome" required></textarea>
            </div>

            <div class="form-group">
                <label for="diagnostic">Diagnostic</label>
                <textarea name="diagnostic" id="diagnostic"></textarea>
            </div>

            <div class="form-actions">
                <input type="submit" value="Soumettre">
            </div>
        </form>
    </div>
</body>
</html>