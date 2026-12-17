<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="modele.Patient" %>
<%
Patient patient = (Patient) request.getAttribute("patient");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche du patient</title>
</head>
<body>
    <div class="container">
        <h1><%= patient.getNom() %> <%= patient.getPrenom() %></h1>

        <div class="patient-info">
            <div class="info-item">
                <span class="info-label">Genre</span>
                <span class="info-value"><%= patient.getGenre() %></span>
            </div>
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
                <span class="info-value">0<%= patient.getNumTel() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Adresse</span>
                <span class="info-value"><%= patient.getAdresse() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">CIN</span>
                <span class="info-value"><%= patient.getCIN() %></span>
            </div>
        </div>

        <div id="consultation">
            
        </div>

        <div class="link">
            <button type="button" onclick="voirConsultations()">Voir les consultations</button>
            <a href="<%= request.getContextPath() %>/Patient/patient?action=L">Retour à la liste</a>
        </div>
    </div>
</body>
<script>    
    async function voirConsultations(){
        try {
            const id = <%= patient.getId() %>;

            const reponse = await fetch('<%= request.getContextPath() %>/Patient/patient?action=C&id=' + id);

            if (!reponse.ok) {
                const err = await reponse.json();
                throw new Error(err.erreur || "Erreur " + reponse.status);
            }

            const p = await reponse.json();

            const div = document.getElementById("consultation");
            const table = document.createElement("table");

            let tr = document.createElement("tr");
            let th = document.createElement("th");

            th.textContent = "Id";
            tr.appendChild(th);

            th = document.createElement("th");
            th.textContent = "Nom et prenom du medecin";
            tr.appendChild(th);

            th = document.createElement("th");
            th.textContent = "Etablissement";
            tr.appendChild(th);

            th = document.createElement("th");
            th.textContent = "Date de consultation";
            tr.appendChild(th);

            th = document.createElement("th");
            th.textContent = "Diagnostic";
            tr.appendChild(th);

            table.appendChild(tr);

            p.forEach(c => {
                tr = document.createElement("tr");

                let td = document.createElement("td");
                td.textContent = c.id;
                tr.appendChild(td);

                td = document.createElement("td");
                td.textContent = c.medecin.nom + " " + c.medecin.prenom;
                tr.appendChild(td);

                td = document.createElement("td");
                td.textContent = c.etablissement.libelle;
                tr.appendChild(td);

                td = document.createElement("td");
                td.textContent = c.date;
                tr.appendChild(td);

                td = document.createElement("td");
                td.textContent = c.diagnostic;
                tr.appendChild(td);

                td = document.createElement("td");
                const a = document.createElement("a");
                a.setAttribute("href", '<%= request.getContextPath() %>/Consultation/consultation?action=D&id=' + c.id);
                a.textContent = "Voir fiche";
                td.appendChild(a);
                tr.appendChild(td);

                table.appendChild(tr);
            });

            div.innerHTML = "";
            div.appendChild(table);

        } catch (e) {
            document.getElementById("consultation").innerText = e.message;
        }
    }

</script>
</html>