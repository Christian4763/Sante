<%@ page import="java.util.Vector" %>
<%@ page import="modele.Patient" %>
<%
Vector<Patient> patients = (Vector<Patient>) request.getAttribute("patients");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des patients</title>
</head>
<body>
    <h1>Liste des patients</h1>
    <ul>
        <%
        for (Patient patient : patients) {
        %>
            <li style="list-style:decimal;">
                Nom: <%= patient.getNom() %><br>
                Prenom: <%= patient.getPrenom() %><br>
                Date de naissance: <%= patient.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %><br>
                Lieu de naissance: <%= patient.getLieuNaissance() %><br>
                Sexe: <%= patient.getGenre() %><br>
                Telephone: <%= patient.getNumTel() %><br>
                CIN: <%= patient.getCIN() %><br>
                Adresse: <%= patient.getAdresse() %><br>
            </li>
            <hr>
        <%
        }
        %>
    </ul>
</body>
</html>