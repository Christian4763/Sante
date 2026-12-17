<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.Medecin" %>
<%@ page import="modele.Specialite" %>
<%!
    static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
    static String telephone(int n) {
        if (n == 0) return "\u2014";
        String s = "0" + n;
        if (s.length() != 10) return s;
        return s.substring(0, 3) + " " + s.substring(3, 5) + " " + s.substring(5, 8) + " " + s.substring(8);
    }
    static String genreLibelle(char g) {
        return g == 'M' ? "Homme" : (g == 'F' ? "Femme" : "Autre");
    }
%>
<%
Medecin medecin = (Medecin) request.getAttribute("medecin");
if (medecin == null) {
    response.sendRedirect(request.getContextPath() + "/Medecin/medecin?action=L");
    return;
}
List<Specialite> specs = medecin.getSpecialites();
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche du médecin</title>
</head>
<body>
    <div class="container">
        <h1><%= esc(medecin.getNom()) %> <%= esc(medecin.getPrenom()) %></h1>

        <div class="patient-info">
            <div class="info-item">
                <span class="info-label">Genre</span>
                <span class="info-value"><%= genreLibelle(medecin.getGenre()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Date de naissance</span>
                <span class="info-value"><%= medecin.getDateNaissance().format(java.time.format.DateTimeFormatter.ofPattern("dd-MM-yyyy")) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Lieu de naissance</span>
                <span class="info-value"><%= esc(medecin.getLieuNaissance()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Téléphone</span>
                <span class="info-value"><%= telephone(medecin.getNumTel()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">CIN</span>
                <span class="info-value"><%= medecin.getCIN() %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Adresse</span>
                <span class="info-value"><%= esc(medecin.getAdresse()) %></span>
            </div>
            <div class="info-item">
                <span class="info-label">Spécialités</span>
                <span class="info-value">
                    <% if (specs == null || specs.isEmpty()) { %>
                        Aucune spécialité
                    <% } else {
                        boolean premier = true;
                        for (Specialite s : specs) { %><%= premier ? "" : ", " %><%= esc(s.getLibelle()) %><% premier = false; } } %>
                </span>
            </div>
        </div>
        <div id="consultation">

        </div>

        <div class="link">
            <button type="button" onclick="voirConsultations()">Voir les consultations</button>
            <a href="<%= request.getContextPath() %>/Medecin/medecin?action=L">Retour à la liste</a>
        </div>
    </div>

    <script>
        async function voirConsultations(){
        try {
            const id = <%= medecin.getId() %>;

            const reponse = await fetch('<%= request.getContextPath() %>/Medecin/medecin?action=C&id=' + id);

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
            th.textContent = "Nom et prenom du patient";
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
                td.textContent = c.patient.nom + " " + c.patient.prenom;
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
</body>
</html>
