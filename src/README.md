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
- Un utilisateur est definit par son pseudo, son nom, son email,son mot de passe,son cellulaire, sa date de creation, ses informations de paiement;
- Le paiement est definit par un ID, type de carte, numero de carte, code de la carte
- Un abonnement a un ID, une date d'abonnement et une date de renouvellement;
- Un Abonnement donne aux ressources;
- Les ressources sont regrouper par id, en films, serie,jeux et documentaires;
- Les ressources sont regroupees par genres;
- Un genre possede un ID, un nom
- Un Film possede un ID, un titre, une duree, une date de publication, un age moyen;
- Une Serie possede un ID, un titre, une date de publication, un age moyen, nombres de saisons



### LES ASSOCIATIONS

Les differentes associations sont :
- Chaque Abonnement est decrit par type d'abonnement;
- Un type d'abonnement possede un ID, est varie selon les finances(Standard avec pub, Standard, Prenium);
- Une serie possede une ou des saisons qui possedent des episodes;
- Une saison possede un ID, un nombre d'episodes, un nom;
- Un Episode possede un ID, un numero de saison, un numero d'episode, un titre, une duree;
- Un profil possede des ressources preferees;
- Les differentes ressources possede des acteurs et des realisateurs;



## DIAGRAMME LOGIQUE

```plantuml
@startuml
hide empty methods
hide empty fields

entity Utilisateur{
    *pseudo : int <<pk>>
    *nom : varchar(30)
    *email : text
    *mot_de_passe : varchar(20)
    *information_paiement : text   
}

entity Profil{
    *id : int <<pk>>
    *titre : varchar(20)
    *categorie : text
    *date_creation : timestamp 
}

entity Abonnement{
    *id : int <<pk>>
    *date_abonnement : timestamp
    *date_renouvellement : timestamp
}

entity Ressource{
    *id : int <<pk>>
    *liste_Film : List<Film>
    *liste_Serie : List<Serie>
    *liste_Jeux : List<Jeu>
    *liste_Documentaire : List<Docummentaire>
}

entity Film {
    *id : int <<pk>>
    *titre : text
    description : text
    *duree : time
    *date_publication : timestamp
    age_moyen : int
}

entity Serie {
    *id : int <<pk>>
    *titre : text
    description : text
    *nbr_saison : int
    *date_publication : timestamp
    age_moyen : int
}

entity Jeu {
    *id : int <<pk>>
    *titre : text
    description : text
    *date_publication : timestamp
    age_moyen : int
}

entity Documentaire {
    *id : int <<pk>>
    *titre : text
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
    type : enum{STANDARD_AVEC_PUB, STANDARD, PRENIUM}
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
    *liste_serie_jouer : List<Serie>
    *liste_film_jouer : List<Film>
    *liste_documentaire_jouer : List<Documentaire>
}

entity Realisateur {
    *id : int <<pk>>
    *nom : text
    *liste_serie_jouer : List<Serie>
    *liste_film_jouer : List<Film>
    *liste_documentaire_jouer : List<Documentaire>
}


Profil "1..*" -- "1" Utilisateur
Abonnement "0..*" -- "1" Utilisateur
TypeAbonnement "1..*" -- "1" Abonnement
Ressource "1" -- "1" Profil : preferee <
Serie "*" -- "1" Ressource
Film "*" -- "1" Ressource
Jeu "*" -- "1" Ressource
Documentaire "*" -- "1" Ressource
Serie "0..*" ---- "1..*" Genre
Jeu "0..*" ---- "1..*" Genre
Film "0..*" ---- "1..*" Genre
Documentaire "0..*" ---- "1..*" Genre
Saison "1..*" -- "1" Serie
Episode "*" -- "1" Saison
Film "0..*" -- "*" Acteur : joue < 
Serie "0..*" -- "*" Acteur : joue < 
Documentaire "0..*" -- "1..*" Acteur : joue < 
Film "0..*" -- "1..*"Realisateur
Serie "0..*" -- "1..*"Realisateur
Documentaire "0..*" -- "1..*"Realisateur
Jeu "0..*" -- "1..*"Realisateur


@enduml
```



