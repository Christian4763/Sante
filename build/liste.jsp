<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="modele.*" %>
<%
Vector<?> liste = null;
if (request.getAttribute("patients") != null) {
    liste = (Vector<Patient>) request.getAttribute("patients");
}
else if (request.getAttribute("medecins") != null) {
    liste = (Vector<Medecin>) request.getAttribute("medecins");
}
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des patients</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container container-large">
        <h1>Liste des <%= liste != null && !liste.isEmpty() ? ((Object) liste.get(0)).getClass().getSimpleName().toLowerCase() : "éléments" %></h1>

        <% if (liste == null || liste.isEmpty()) { %>
            <p class="empty">Aucun <%= liste != null && !liste.isEmpty() ? ((Object) liste.get(0)).getClass().getSimpleName().toLowerCase() : "élément" %> enregistré.</p>
        <% }
            else { %>
            <div class="patient-list">
            <%
            int numero = 1;
            if(liste != null && !liste.isEmpty() && liste.get(0) instanceof Patient) {
                Vector<Patient> patients = (Vector<Patient>) liste;
            for (Patient patient : patients) {
            %>
                <div class="patient-card" id="patient-<%= patient.getId() %>">
                    <div class="patient-header">
                        <span class="patient-number"><%= numero++ %></span>
                        <span class="patient-name">
                            <a href="patient?action=F&id=<%= patient.getId() %>">
                                <%= patient.getNom() %> <%= patient.getPrenom() %>
                            </a>
                        </span>
                        <span class="badge"><%= patient.getGenre() %></span>
                        <button type="button" class="btn-supprimer" data-id="<%= patient.getId() %>">Supprimer</button>
                    </div>
                </div>
            <%
                }
            }
            else if(liste != null && !liste.isEmpty() && liste.get(0) instanceof Medecin) {
                Vector<Medecin> medecins = (Vector<Medecin>) liste;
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
        <% } %>
        <div class="link">
            ajouter : <a href="form.jsp">Formulaire</a>
        </div>
    </div>

    <script>
    document.querySelectorAll('.btn-supprimer').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (!confirm('Supprimer ce patient ?')) return;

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
                        '<p class="empty">Aucun patient enregistré.</p>';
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