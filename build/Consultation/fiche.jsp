<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.*" %>
<%!
    static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>
<%
    if(request.getAttribute("consultation") == null) {
        response.sendRedirect(request.getContextPath() + "/Consultation/consultation?action=L");
        return;
    }
    Consultation consultation = (Consultation) request.getAttribute("consultation");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche de la consultation</title>
</head>
<body>
    <div class="container">
        <div class="patient-info">
            <div class="info-item">
                <span class="info-label">Nom et prenom du patient</span>
                <span class="info-value"><%= esc(consultation.getPatient().getNom()) %> <%= esc(consultation.getPatient().getPrenom()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">nom et prenom du medecin</span>
                <span class="info-value">
                    <%= esc(consultation.getMedecin().getNom()) %> <%= esc(consultation.getMedecin().getPrenom()) %>
                </span>
            </div>
            <div class="info-item">
                <span class="info-label">Date de la consultation</span>
                <span class="info-value"><%= consultation.getDate().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Etablissement</span>
                <span class="info-value"><%= esc(consultation.getEtablissement().getLibelle()) %></span>
            </div>
            <div class="info-item">
                <table>
                    <tr>
                        <th>Poids</th>
                        <th>Température</th>
                        <th>BPM</th>
                        <th>Tension Systolique</th>
                        <th>Tension Dastolique</th>
                    </tr>
                    <tr>
                        <td><%= consultation.getPoids() %> Kg</td>
                        <td><%= consultation.getTemperature() %> °C</td>
                        <td><%= consultation.getBPM() %></td>
                        <td><%= consultation.getTensionSystolique() %></td>
                        <td><%= consultation.getTensionDiastolique() %></td>
                    </tr>
                </table>
            </div>
            <div class="info-item">
                <span class="info-label">Symptômes :</span>
                <span class="info-value"><%= esc(consultation.getSymptomes()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Diagnostic :</span>
                <span class="info-value"><%= esc(consultation.getDiagnostic()) %></span>
            </div>
        </div>

        <div id="consultation">

        </div>

        <div class="link">
            <a href="<%= request.getContextPath() %>/Consultation/consultation?action=L">Retour à la liste</a>
        </div>
    </div>
</body>
</html>