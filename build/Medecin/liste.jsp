<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="java.util.List" %>
<%@ page import="modele.*" %>
<%!
    static String esc(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }
%>
<%
if(request.getAttribute("medecins") == null) {
    response.sendRedirect(request.getContextPath() + "/Medecin/medecin?action=L");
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
</head>
<body>
    <div class="container container-large">
        <h1>Liste des médecins</h1>

        <form action="<%= request.getContextPath() %>/Medecin/medecin" method="get">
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
                <a href="<%= request.getContextPath() %>/Medecin/medecin?action=L">Réinitialiser</a>
            </div>
        </form>

        <% if (medecins == null || medecins.isEmpty()) { %>
            <p class="empty">Aucun médecin trouvé.</p>
        <% } else { %>
            <div class="table-wrap">
                <table class="table-medecins">
                    <thead>
                        <tr><th>Nom</th><th>Genre</th><th>Spécialités</th><th></th></tr>
                    </thead>
                    <tbody>
                    <% for (Medecin medecin : medecins) {
                        List<Specialite> specs = medecin.getSpecialites();
                    %>
                        <tr>
                            <td><a href="<%= request.getContextPath() %>/Medecin/medecin?action=D&id=<%= medecin.getId() %>"><strong><%= esc(medecin.getNom()) %> <%= esc(medecin.getPrenom()) %></strong></a></td>
                            <td><span class="badge"><%= medecin.getGenre() %></span></td>
                            <td>
                                <% if (specs == null || specs.isEmpty()) { %>
                                    <span class="discret">&mdash;</span>
                                <% } else {
                                    int rang = 0;
                                    int visibles = 2;
                                %>
                                    <div class="specs">
                                    <% for (Specialite sp : specs) { %>
                                        <span class="puce<%= rang >= visibles ? " puce-cachee" : "" %>"><%= esc(sp.getLibelle()) %></span>
                                    <% rang++; } %>
                                    <% if (specs.size() > visibles) { %>
                                        <button type="button" class="puce puce-bouton" data-plus="+<%= specs.size() - visibles %>">+<%= specs.size() - visibles %></button>
                                    <% } %>
                                    </div>
                                <% } %>
                            </td>
                            <td><button type="button" class="btn-supprimer" data-id="<%= medecin.getId() %>">Supprimer</button></td>
                        </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
        <div class="link">
            ajouter : <a href="<%= request.getContextPath() %>/Medecin/form.jsp">Formulaire</a>
        </div>
    </div>

    <script>
    // Déplier / replier les spécialités d'un médecin
    document.addEventListener('click', function (e) {
        var bouton = e.target.closest('.puce-bouton');
        if (!bouton) return;
        var ouvert = bouton.closest('.specs').classList.toggle('ouvert');
        bouton.textContent = ouvert ? 'Réduire' : bouton.dataset.plus;
    });

    // Suppression (archivage) d'un médecin
    document.querySelectorAll('.btn-supprimer').forEach(function (btn) {
        btn.addEventListener('click', function () {
            if (!confirm('Supprimer ce médecin ?')) return;

            fetch('<%= request.getContextPath() %>/Medecin/medecin', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=S&id=' + encodeURIComponent(btn.dataset.id)
            })
            .then(function (response) {
                return response.json().then(function (data) {
                    if (!response.ok || !data.success) {
                        throw new Error(data.message || 'Erreur serveur');
                    }
                });
            })
            .then(function () {
                window.location.href = '<%= request.getContextPath() %>/Medecin/medecin?action=L';
            })
            .catch(function (err) {
                alert('Suppression impossible : ' + err.message);
            });
        });
    });
    </script>
</body>
</html>
