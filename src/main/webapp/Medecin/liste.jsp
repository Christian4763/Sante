<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%
if(request.getAttribute("medecins") == null) {
    response.sendRedirect("medecin?action=L");
    return;
}
Vector<Medecin> medecins = (Vector<Medecin>) request.getAttribute("medecins");

// Valeurs du filtre (pour les réafficher dans le formulaire)
String nomFiltre = request.getParameter("nom");
nomFiltre = (nomFiltre == null) ? "" : nomFiltre.trim();
nomFiltre = nomFiltre.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
String[] cochees = request.getParameterValues("specialites");
List<Specialite> dispo = (List<Specialite>) request.getAttribute("specialites_disponibles");
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des médecins</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container container-large">
        <h1>Liste des médecins</h1>

        <form action="medecin" method="get">
            <input type="hidden" name="action" value="F">
            <div class="form-group">
                <label for="nom">Nom du médecin</label>
                <input type="text" id="nom" name="nom" value="<%= nomFiltre %>">
            </div>
            <div class="form-group">
                <label>Spécialités</label>
                <div class="specialites-box">
                <% if (dispo != null) {
                    for (Specialite sp : dispo) {
                        boolean coche = false;
                        if (cochees != null) {
                            for (String c : cochees) {
                                if (c.equals(String.valueOf(sp.getId()))) { coche = true; }
                            }
                        }
                %>
                    <label class="specialite-item">
                        <input type="checkbox" name="specialites" value="<%= sp.getId() %>" <%= coche ? "checked" : "" %>>
                        <span><%= sp.getLibelle() %></span>
                    </label>
                <%  }
                } %>
                </div>
            </div>
            <div class="form-actions">
                <input type="submit" value="Filtrer">
            </div>
            <div class="link">
                <a href="medecin?action=L">Réinitialiser</a>
            </div>
        </form>

        <% if (medecins == null || medecins.isEmpty()) { %>
            <p class="empty">Aucun médecin enregistré.</p>
        <% }
            else { %>
            <div class="patient-list">
            <%
            int numero = 1;
                for (Medecin medecin : medecins) {
                    %>
                <div class="patient-card" id="patient-<%= medecin.getId() %>">
                    <div class="patient-header">
                        <span class="patient-number"><%= numero++ %></span>
                        <span class="patient-name">
                            <a href="medecin?action=F&id=<%= medecin.getId() %>">
                                <%= medecin.getNom() %> <%= medecin.getPrenom() %>
                            </a>
                        </span>
                        <span class="badge"><%= medecin.getGenre() %></span>
                        <button type="button" class="btn-supprimer" data-id="<%= medecin.getId() %>">Supprimer</button>
                    </div>
                </div>
            <%
                }
            }
            %>
            </div>
        <div class="link">
            ajouter : <a href="form.jsp">Formulaire</a>
        </div>
    </div>

    <script>
    document.querySelectorAll('.btn-supprimer').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (!confirm('Supprimer ?')) return;

            const id = btn.dataset.id;
            fetch('patient', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=S&id=' + encodeURIComponent(id)
            })
            .then(function (response) {
                return response.json().then(function (data) {
                    if (!response.ok || !data.success) {
                        throw new Error(data.message || 'Erreur serveur');
                    }
                });
            })
            .then(function () {
                document.getElementById('patient-' + id).remove();

                const cartes = document.querySelectorAll('.patient-card');
                cartes.forEach(function (carte, index) {
                    carte.querySelector('.patient-number').textContent = index + 1;
                });

                if (cartes.length === 0) {
                    document.querySelector('.patient-list').outerHTML =
                        '<p class="empty">Aucun Medecin enregistré.</p>';
                }
            })
            .catch(function (err) {
                alert('Suppression impossible : ' + err.message);
            });
        });
    });
    </script>
</body>
</html>