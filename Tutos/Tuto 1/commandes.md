# Vérification de l'environnement MySQL & Workbench

## 1. Informations du service Windows MySQL

- **Nom du SGBDR :** MySQL Server 8.0.46
- **Mode d'exécution :** Service Windows natif
- **Nom du service :** MySQL80
- **Démarrage automatique :** Activé
- **Hôte :** 127.0.0.1 (localhost)
- **Port d'écoute :** 3306
- **Utilisateur administrateur :** root
- **Mot de passe configuré :** Configuré lors de l'installation
- **Client d'administration :** MySQL Workbench 8.0.47

## 2. Requête de diagnostic exécutée

```sql
SELECT VERSION();
```

## 3. Résultat obtenu

```text
VERSION()
8.0.46
```

- Connexion établie avec succès depuis MySQL Workbench.
- Le serveur MySQL répond correctement aux requêtes SQL.
- La version du serveur a été vérifiée avec succès.

## 4. Conclusion

L'environnement MySQL Server et MySQL Workbench est installé et configuré avec succès. Le serveur fonctionne comme un service Windows et la connexion locale est opérationnelle.