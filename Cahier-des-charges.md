# Cahier des charges - dream daddy

Cette page spécifie les différentes fonctionnalités que doit fournir notre application web.

## Description de l'application

Notre application a pour but de présenter différents donneurs de spermes que les chercheurs peuvent choisir à la façon de tinder.

Les profils donneurs contiendront les informations suivantes (pas toutes seront obligatoires):

* Une photo
* Etat civil
* Education
* Antécédants judiciaires
* Antécédants médicaux
* Antécédants familiaux (maladies génétiques)
* Date de naissance
* Couleur de peau
* Couleur de cheveux
* Couleur des yeux
* Description (l'utilisateur peut y mettre ce qu'il veut)

Les profils chercheurs auront quant à eux un profil différent. Ces derniers contiendront :

* Photo
* Description (l'utilisateur peut y mettre ce qu'il veut)
* Choix d'anonymat

Un profil de chercheurs peut être composé d'une personne seule ou un couple mais le compte est unique.


## Objectifs

### Primaires

* Authentification
* Création d'un profil
* Page d'accueil: s'enregistrer/s'authentifier, et selon si c'est un profil donneur/chercheur, la page d'accueil sera pas la même (chercheurs: options de recherche de donneurs, donneurs: notifications)
* Swipe de profil (Choix oui/non)
* Mode aléatoire avec option sélective (exclure des caractèristiques)
* Recherche par critères
* Prise en compte du historique des swipe (pas proposer 2 fois les mêmes personnes)
* Système de messagerie
* Pouvoir bloquer des comptes (éviter de se faire spamer)


### Secondaires

* Poser une question à un donneur sur son profil public
* Répondre aux questions posés
* Animations
* Pour donneurs: notifications (nouveaux commentaires/swipes positifs) depuis dernière connexion
