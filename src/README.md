# APPLICATION DE STREAMING DE FILMS, SERIES ET DOCUMENTAIRES

**Auteur :** Stephane Waren Mbianjeu Ndje\
**Numero de DA :** 2455762\
**Github :** Stephane-Waren\

## DESCRIPTION

Mon application est une application de straming video style Netflix.
Voici les criteres de mon application qui ont servient a creer les differents diagrammes:

- Un profil doit etre creer par un utilisateur;
- Un profil doit avoir un ID, un titre, une categorie(admin,jeunesse,enfant),une date de creation;
- Un utilisateur est un compte netflix en quelque sorte qui a un profil et possede un type d'abonnement;
- Un utilisateur est definit par son pseudo, son nom, son email,son mot de passe,son cellulaire, sa date de creation,
  ses informations de paiement;
- Le paiement est definit par un ID, type de carte, numero de carte, code de la carte
- Un abonnement a un ID, une date d'abonnement et une date de renouvellement;
- Les ressources film,serie, docmentaires et jeux sont regroupees par genres;
- Un genre possede un ID, un nom
- Un Film possede un ID, un titre, une duree, une date de publication, un age moyen;
- Une Serie possede un ID, un titre, une date de publication, un age moyen, nombres de saisons

### LES ASSOCIATIONS

Les differentes associations sont :

- Chaque Abonnement est decrit par type d'abonnement;
- Un type d'abonnement possede un ID, est varie selon les finances(Standard avec pub, Standard, Premium);
- Une serie possede une ou des saisons qui possedent des episodes;
- Une saison possede un ID, un nombre d'episodes, un nom;
- Un Episode possede un ID, un numero de saison, un numero d'episode, un titre, une duree;
- Un profil possede des films,series,documentaires et jeux preferees;
- Les differentes ressources possede des acteurs et des realisateurs;

## DIAGRAMME LOGIQUE

```plantuml
@startuml
hide empty methods
hide empty fields

entity Utilisateur{
    *id: int <<pk>>
    *pseudo : varchar(20)
    *nom : varchar(30)
    *email : text
    *mot_de_passe : varchar(20)
}

entity Profil{
    *id : int <<pk>>
    *titre : varchar(20)
    *categorie : enum{ADMIN,ENFANT,JEUNESSE}
    *date_creation : timestamp 
}

entity Abonnement{
    *id : int <<pk>>
    *date_abonnement : timestamp
    *date_renouvellement : timestamp
}


entity Film {
    *id : int <<pk>>
    *titre : text
    description : text
    *duree : int
    *date_publication : timestamp
    age_moyen : int
}

entity Serie {
    *id : int <<pk>>
    *titre : text
    description : text
    *nbr_saison : int
    *date_publication : date
    age_moyen : int
}

entity Jeu {
    *id : int <<pk>>
    *titre : text
    description : text
    *date_publication : date
    age_moyen : int
}

entity Documentaire {
    *id : int <<pk>>
    *titre : text
    description : text
    *duree : int
    *date_publication : timestamp
    description : text
}

entity Genre {
    *id : int <<pk>>
    *nom : varchar(30)
    description : text
}

entity TypeAbonnement{
    *id : int <<pk>>
    *type : enum{STANDARD_AVEC_PUB, STANDARD, PREMIUM}
}
entity Saison{
    *id : int <<pk>>
    *numero : int
    *nbr_episode : int 
}

entity Episode{
    *id : int <<pk>>
    titre : text
    description : text
    *numero : int
    *numero_saison : int 
    *duree : time
}

entity Acteur {
    *id : int <<pk>>
    *nom : text
}

entity Realisateur {
    *id : int <<pk>>
    *nom : text
}
entity Paiement {
    *id :int <<pk>>
    *type_carte : enum {VISA,MASTERCARD}
    *numero_carte : varchar(20)
    *date_expiration: date
    
}


Profil "0..*" -- "1" Utilisateur
Abonnement "0..*" -- "1" Utilisateur
TypeAbonnement "1" -- "0..*" Abonnement
Paiement "0..*" -- "1" Utilisateur

Profil "0..*" -- "0..*" Serie : a et prefere>
Profil "0..*" -- "0..*" Film :a et prefere>
Profil "0..*" -- "0..*" Documentaire :a et prefere> 
Profil "0..*" -- "0..*" Jeu :a et prefere>

Serie "0..*" -- "1..*" Genre
Jeu "0..*" -- "1..*" Genre
Film "0..*" -- "1..*" Genre
Documentaire "0..*" -- "1..*" Genre
Saison "1..*" -- "1" Serie
Episode "0..*" -- "1" Saison
Film "0..*" -- "*" Acteur : joue < 
Serie "0..*" -- "*" Acteur : joue < 
Documentaire "0..*" -- "0..*" Acteur : joue < 
Film "0..*" -- "1..*"Realisateur
Serie "0..*" -- "1..*"Realisateur
Documentaire "0..*" -- "1..*"Realisateur
Jeu "0..*" -- "1..*"Realisateur


@enduml
```

[//]: # (Diagramme Physique)

## DIAGRAMME PHYSIQUE

```plantuml
@startuml
!define TABLE(name,desc) class name as "desc" << (T,#FFAAAA) >>
!define PK(x) <u>x</u>
!define FK(x) <i>x</i>
hide empty methods
hide empty fields

TABLE(Utilisateur,"Utilisateur"){
    *PK(id): int 
    *pseudo : varchar(20)
    *nom : varchar(30)
    *email : text
    *mot_de_passe : varchar(20)
}

TABLE(Profil,"Profil"){
    *PK(id) : int
    *titre : varchar(20)
    *categorie : enum{ADMIN,ENFANT,JEUNESSE}
    *date_creation : timestamp 
    *FK(id_utilisateur) : int
}

TABLE(Abonnement,"Abonnement"){
    *PK(id) : int 
    *date_abonnement : timestamp
    *date_renouvellement : timestamp
    *FK(id_utilisateur) : int
    *FK(id_type_abonnement) : int 
}


TABLE(Film,"Film") {
    *PK(id) : int 
    *titre : text
    description : text
    *duree : int
    *date_publication : timestamp
    age_moyen : int
}

TABLE(Serie,"Serie") {
    *PK(id) : int 
    *titre : text
    description : text
    *nbr_saison : int
    *date_publication : date
    age_moyen : int
}

TABLE(Jeu,"Jeu") {
    *PK(id) : int 
    *titre : text
    description : text
    *date_publication : timestamp
    age_moyen : int
}

TABLE(Documentaire,"Documentaire") {
    *PK(id) : int
    *titre : text
    description : text
    *duree : time
    *date_publication : timestamp
    description : text
}

TABLE(Genre,"Genre") {
    *PK(id) : int
    *nom : varchar(30)
    description : text
}

TABLE(TypeAbonnement,"TypeAbonnement"){
    *PK(id) : int 
    *type : enum{STANDARD_AVEC_PUB, STANDARD, PREMIUM}
}
TABLE(Saison,"Saison"){
    *PK(id) : int 
    *numero : int
    *nbr_episode : int 
    *FK(id_serie) : int
}

TABLE(Episode,"Episode"){
    *PK(id) : int 
    titre : text
    description : text
    *numero : int
    *numero_saison : int 
    *duree : time
    *FK(id_saison) : int
}

TABLE(Acteur,"Acteur") {
    *PK(id) : int 
    *nom : text
}

TABLE(Realisateur,"Realisateur") {
    *PK(id) : int 
    *nom : text
}
TABLE(Paiement,"Paiement") {
    *PK(id) :int 
    *type_carte : enum {VISA,MASTERCARD}
    *numero_carte : varchar(20)
    *date_expiration: date
    *FK(id_utilisateur) : int
    
}


Profil "0..*" -- "1" Utilisateur
Abonnement "0..*" -- "1" Utilisateur
TypeAbonnement "1" -- "0..*" Abonnement
Paiement "0..*" -- "1" Utilisateur

'Profil "0..*" -- "0..*" Serie : a et prefere>

TABLE(Profil_Serie,"Profil_Serie"){
    *PK(FK(id_profil)) : int
    *PK(FK(id_serie)) : int
}
Profil "1" -- "0..*" Profil_Serie
Profil_Serie "0..*" -- "1" Serie

'Profil "0..*" -- "0..*" Film :a et prefere>

TABLE(Profil_Film,"Profil_Film"){
    *PK(FK(id_profil)) : int 
    *PK(FK(id_film)) : int 
}
Profil "1" -- "0..*" Profil_Film
Profil_Film "0..*" -- "1" Film

'Profil "0..*" -- "0..*" Documentaire :a et prefere> 

TABLE(Profil_Documentaire,"Profil_Documentaire"){
    *PK(FK(id_profil)) : int 
    *PK(FK(id_documentaire)) : int 
}
Profil "1" -- "0..*" Profil_Documentaire
Profil_Documentaire "0..*" -- "1" Documentaire

'Profil "0..*" -- "0..*" Jeu :a et prefere>

TABLE(Profil_Jeu,"Profil_Jeu"){
    *PK(FK(id_profil)) : int 
    *PK(FK(id_jeu)) : int 
}
Profil "1" -- "0..*" Profil_Jeu
Profil_Jeu "0..*" -- "1" Jeu


'Film "0..*" -- "1..*" Genre

TABLE(Genre_Film,"Genre_Film"){
    *PK(FK(id_genre)) : int
    *PK(FK(id_film)) : int
}
Film "1" -- "1..*" Genre_Film
Genre_Film "0..*" -- "1" Genre

'Serie "0..*" -- "1..*" Genre

TABLE(Genre_Serie,"Genre_Serie"){
    *PK(FK(id_genre)) : int
    *PK(FK(id_serie)) : int
}
Serie "1" -- "1..*" Genre_Serie
Genre_Serie "0..*" -- "1" Genre

'Jeu "0..*" -- "1..*" Genre

TABLE(Genre_Jeu,"Genre_Jeu"){
    *PK(FK(id_genre)) : int
    *PK(FK(id_jeu)) : int
}
Jeu "1" -- "1..*" Genre_Jeu
Genre_Jeu "0..*" -- "1" Genre

'Documentaire "0..*" -- "1..*" Genre

TABLE(Genre_Documentaire,"Genre_Documentaire"){
    *PK(FK(id_genre)) : int
    *PK(FK(id_documentaire)) : int
}
Documentaire "1" -- "1..*" Genre_Documentaire
Genre_Documentaire "0..*" -- "1" Genre

Saison "1..*" -- "1" Serie
Episode "0..*" -- "1" Saison

'Film "0..*" -- "*" Acteur : joue <

TABLE(Acteur_Film,"Acteur_Film"){
    *PK(FK(id_acteur)) : int
    *PK(FK(id_film)) : int
}
Film "1" -- "0..*" Acteur_Film
Acteur_Film "0..*" -- "1" Acteur
 
'Serie "0..*" -- "*" Acteur : joue < 

TABLE(Acteur_Serie,"Acteur_Serie"){
    *PK(FK(id_acteur)) : int
    *PK(FK(id_serie)) : int
}
Serie "1" -- "0..*" Acteur_Serie
Acteur_Serie "0..*" -- "1" Acteur

'Documentaire "0..*" -- "0..*" Acteur : joue <

TABLE(Acteur_Documentaire,"Acteur_Documentaire"){
    *PK(FK(id_acteur)) : int
    *PK(FK(id_documentaire)) : int
}
Documentaire "1" -- "0..*" Acteur_Documentaire
Acteur_Documentaire "0..*" -- "1" Acteur
 
'Film "0..*" -- "1..*"Realisateur

TABLE(Realisateur_Film,"Realisateur_Film"){
    *PK(FK(id_realisateur)) : int
    *PK(FK(id_film)) : int
}
Film "1" -- "1..*" Realisateur_Film
Realisateur_Film "0..*" -- "1" Realisateur

'Serie "0..*" -- "1..*"Realisateur

TABLE(Realisateur_Serie,"Realisateur_Serie"){
    *PK(FK(id_realisateur)) : int
    *PK(FK(id_serie)) : int
}
Serie "1" -- "1..*" Realisateur_Serie
Realisateur_Serie "0..*" -- "1" Realisateur

'Documentaire "0..*" -- "1..*"Realisateur

TABLE(Realisateur_Documentaire,"Realisateur_Documentaire"){
    *PK(FK(id_realisateur)) : int
    *PK(FK(id_documentaire)) : int
}
Documentaire "1" -- "1..*" Realisateur_Documentaire
Realisateur_Documentaire "0..*" -- "1" Realisateur

'Jeu "0..*" -- "1..*"Realisateur

TABLE(Realisateur_Jeu,"Realisateur_Jeu"){
    *PK(FK(id_realisateur)) : int
    *PK(FK(id_jeu)) : int
}
Jeu "1" -- "1..*" Realisateur_Jeu
Realisateur_Jeu "0..*" -- "1" Realisateur


@enduml
```


## GUIDE D'INSTALLATION

Pour installer la base:
- D'abord excecuter le script de creation du fichier netflix_create.sql;
- Ensuite une fois la base creer ,execute le fichier pour inserer les donnees fictives dans la base dans le fichier netflix_insert;
- Pour tester quelques requetes execute le fichier netflix_select;

lien vers la video: https://cegepdrummond-my.sharepoint.com/:v:/g/personal/stephanewaren_mbianjeundje_etu_cegepdrummond_ca/IQAto64ssFKhQrz89m8SyYCkAXl0vSw8_s3PmBt4w73t2kk?e=eHSein