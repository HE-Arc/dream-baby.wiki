% Dream Baby
% Kim Aurore Biloni, Célien Donzé & Sergiy Goloviatinski
% 19 Décembre 2018

## Qu'est-ce que c'est

* Tinder de dons de sperme et d'ovules
* _INeedAnAppFor.com_ (fermé)
* Drôle
* Aborder un sujet complexe de manière plus légère
  * beaucoup de démarche
  * thème sensible, controversé

## Démonstration

[Let's find our dream donor !](https://dreamdaddy.srvz-webapp.he-arc.ch/)

<aside class="notes">
1. Register Donor
2. Edit profil -> upload pp
3. Open new tab in private mode ;)
4. Register Seeker
5. Edit criteria to fit donor
6. Swipe
7. History
8. Ask a question to new donor
9. log as Donor and respond
</aside>

## Rôles

* _Loggin only_
* Deux types d'utilisateurs
* Requêtes et accés aux pages adaptées au type

## Rôles - _en code_

```php
if (Auth::check()) {
    switch(Auth::user()->user_type_id){
        case 1: // Donor
            return view(...);
        case 2: // Seeker
            return view(...);
    }
else { return view('home'); }
```

## Swipe

* AJAX avec fetch API
* Bibliothèque js "Swiper"
* Utilisation d'une file en js

## Swipe

![](https://i.ibb.co/Jd2rzGn/Untitled-Diagram-3.png)

<aside class="notes">
* Au chargement de la page, n donors sont envoyés depuis controlleur pour peupler la file
* Navigateur -> serveur pour stocker dans swipeHistory donor + enleve ce donor de la tête de file
* Serveur -> navigateur pour envoyer prochain donor random filtré selon critères + mets ce donor en queue de file
</aside>

## Filtrage des critères
* White list utilisée pour filtrer les critères
* Critères multivalués, pas évident à conceptiualiser

## Filtrage des critères
![](https://cdn.discordapp.com/attachments/524584735356485662/524679393105281025/Capture_decran_du_2018-12-18_21.08.21.png)



## Image du donneur

* Laravel Storage
* Les images sont stockées sur le serveur
```php
// enregistrer une image
Storage::disk('local')->put($filename, File::get($image));

// action du controler
$file = Storage::disk('local')->get($filename);
return new Response($file, 200);
```

## Questions

* Seuls les donneurs en reçoivent
* Seulement si swipe positif
* Contact, précisions
* Choix d'anonymat
* Suppression des questions et réponses

## Questions - schéma

![](https://i.imgur.com/XQkmvKq.png)

_Answer dépend de Question_

<aside class="notes">
Appartient aux deux types -> suppression possible pour les deux
</aside>

## Améliorations

* Messagerie privée
    * blocage utilisateur
    * compléter les questions-réponses
* Intégrer les organisations officielles 
* Notifications pour les questions (NodeJS?)
* Ratio "like/dislike" pour les donneurs
* Ajouter de nouveaux critères

<aside class="notes">
* prendre contact avec l'entité officielle pour commencer les démarches
* Server Nodejs
</aside>