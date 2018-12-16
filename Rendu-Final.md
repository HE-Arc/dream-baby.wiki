# Rendu Final

## Adresse de l'application
L'application est disponible à cette adresse: [https://dreamdaddy.srvz-webapp.he-arc.ch/](https://dreamdaddy.srvz-webapp.he-arc.ch/)  

## Changement par rapport au cahier des charges originel

### Donneurs (donors)

* L'état civil, l'éducation et les antécédents judiciaires n'ont pas été ajoutés aux informations car nous en avions prévu trop. Une sélection des plus pertinents a été réalisée.

### Chercheurs (seekers)

* Le choix d'anonymat a été implémenté sur les questions posés au donneurs.
* La photo du chercheur étant inutile, nous avons décidé de ne pas l'implémenter. La photo du donneur est beaucoup plus importante.

### Objectifs secondaires

Ces objectifs étant à implémenter uniquement si le temps le permettait, voici ceux qui sont disponibles:
* Poser une question à un donneur sur son profil public
* Répondre aux questions posés

Quelques animations simples sont aussi visibles sur l'application.

#### Version finale de la base de données

![databaseVfinal](https://cdn.discordapp.com/attachments/523875888497164319/523900586597548032/db.png)

Les tables `eye_colors`, `hair_colors` et `ethnicities` n'étaient pas prévues dans la conception, mais servent à garder les valeurs possibles pour la couleur des yeux, la couleur des cheveux et l’ethnie.  
De plus, la gestion des critères de tri des chercheurs se fait avec les tables `criterias`, également non-prévues dans la conception. Ces tables servent à faire la liaison entre les choix de critères des chercheurs et les valeurs existantes pour ces critères dans la base de données (mode whitelist).

## Documentation phpdoc

Des commentaires respectants le format phpdoc ont été écrit dans le code php. Si le lecteur y tient, il a la possibilité de la générer.

## Marche à suivre pour la mise en production

1) Se connecter en ssh au serveur depuis le réseau interne de la HE-Arc: `ssh poweruser@srvz-webapp.he-arc.ch –p2255`
2) Se déplacer dans le dossier `~/www/app`
3) Modifier le fichier `app/Http/Middleware/TrustProxies.php` avec la ligne `protected $proxies = "*";`
4) Aller dans app/config et executer `cp ../../app.php app.php` qui va remplacer le fichier `app.php` par sa sauvegarde sur le serveur
5) Toujours dans app/config, executer `cp ../../database.php database.php` pour remplacer le fichier `database.php` par sa sauvegarde sur le serveur
6) Exécuter `composer install` pour installer les packets php
7) Exécuter `npm install` pour installer les paquets npm
8) Exécuter `npm run prod` pour compiler le scss et le javascript en mode production
9) Exécuter `php artisan migrate:refresh --seed` si la base de données est déjà remplie (attention: supprime tout ce qui a été ajouté par les utilisateurs) ou alors executer `php artisan migrate --seed` si la base de données est vide.