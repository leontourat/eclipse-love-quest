# Éclipse V2 — installation

1. Sauvegarder le dépôt et la base D1 avant modification. Ne pas supprimer la base ni le bucket.
2. Importer les fichiers de cette archive à la racine du dépôt GitHub existant (pas le dossier eclipse). Conserver dans wrangler.jsonc l'identifiant D1 de votre ancienne configuration : remplacer REMPLACER_PAR_ID_D1 par votre ID réel avant le commit. Conserver le secret ADMIN_PASSWORD dans Cloudflare.
3. Dans D1 > eclipse-db > Console, exécuter migration-v2.sql (copier son contenu). Elle ajoute 30 étapes aux positions 4 à 33 sans effacer les anciennes. Les positions déjà occupées sont ignorées. Vérifier les étapes dans l'administration. Pour une base neuve, exécuter d'abord schema.sql.
4. Déployer le Worker depuis GitHub et ouvrir son URL workers.dev, pas GitHub Pages. Vérifier les bindings DB et PHOTOS.
5. Dans l'administration, personnaliser les énigmes, surtout la dernière (mot de passe de démonstration eclipse), puis tester avec une équipe. Le lieu final n'est pas géolocalisé automatiquement : définir l'indice et la destination selon votre carte RP. Les trois anciennes énigmes restent au début ; les modifier ou les supprimer dans l'administration si elles n'ont pas de progression.

Les réponses sont vérifiées côté serveur. Les symboles sont une légende de substitution, pas de vrais hiéroglyphes égyptiens. Les roues et cadenas sont des aides interactives ; la réponse est saisie ou reportée dans le formulaire. Les photos doivent être validées par un administrateur. Les exports ZIP et l'impression PDF restent disponibles. Les énigmes et les étapes existantes ne sont pas réinitialisées par la migration.
