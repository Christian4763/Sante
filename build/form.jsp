<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Formulaire de patient</title>
</head>
<body>
    <h1>Formulaire de patient</h1>
    <form action="patient" method="post">
        <label for="nom">Nom:</label>
        <input type="text" id="nom" name="nom" required><br><br>

        <label for="prenom">Prenom:</label>
        <input type="text" id="prenom" name="prenom" required><br><br>

        <label for="dateNaissance">Date de naissance:</label>
        <input type="date" id="dateNaissance" name="dateNaissance" required><br><br>
        <label for="lieuNaissance">Lieu de naissance:</label>
        <input type="text" id="lieuNaissance" name="lieuNaissance" required><br><br>
        
        <label for="sexe">Sexe:</label>
        <select id="sexe" name="sexe" required>
            <option value="">Selectionnez</option>
            <option value="M">Homme</option>
            <option value="F">Femme</option>
            <option value="A">Autre</option>
        </select><br><br>

        <label for="adresse">Adresse:</label>
        <input type="text" id="adresse" name="adresse" required><br><br>


        <label for="telephone">Telephone:</label>
        <input type="text" id="telephone" name="telephone"><br><br>

        <label for="cin">CIN:</label>
        <input type="text" id="cin" name="cin"><br><br>

        <input type="submit" value="Soumettre">
</body>
</html>