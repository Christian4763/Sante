<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="modele.Patient" %>
<%
Vector<Patient> patients = (Vector<Patient>) request.getAttribute("patients");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des patients</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container container-large">
        <h1>Liste des patients</h1>

        <% if (patients == null || patients.isEmpty()) { %>
            <p class="empty">Aucun patient enregistré.</p>
        <% } else { %>
            <div class="patient-list">
            <%
            int numero = 1;
            for (Patient patient : patients) {
            %>
                <div class="patient-card">
                    <div class="patient-header">
                        <span class="patient-number"><%= numero++ %></span>
                        <span class="patient-name">
                            <%= patient.getNom() %> <%= patient.getPrenom() %>
                        </span>
                        <span class="badge"><%= patient.getGenre() %></span>
                    </div>

                    <div class="patient-info">
                        <div class="info-item">
                            <span class="info-label">Date de naissance</span>
                            <span class="info-value">
                                <%= patient.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %>
                            </span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Lieu de naissance</span>
                            <span class="info-value"><%= patient.getLieuNaissance() %></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">Téléphone</span>
                            <span class="info-value"><%= patient.getNumTel() %></span>
                        </div>
                        <div class="info-item">
                            <span class="info-label">CIN</span>
                            <span class="info-value"><%= patient.getCIN() %></span>
                        </div>
                        <div class="info-item info-wide">
                            <span class="info-label">Adresse</span>
                            <span class="info-value"><%= patient.getAdresse() %></span>
                        </div>
                    </div>
                </div>
            <%
            }
            %>
            </div>
        <% } %>
    </div>
</body>
</html>