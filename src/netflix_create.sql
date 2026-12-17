drop schema if exists bd_netflix cascade;


create schema bd_netflix;
set search_path to bd_netflix;

create table utilisateur
(
    id           integer primary key generated always as identity,
    nom          varchar(30) not null,
    pseudo       varchar(20) not null,
    email        text        not null,
    mot_de_passe varchar(20) not null
);

create type type_abonnement_enum as enum ('STANDARD_AVEC_PUB','STANDARD','PREMIUM');
create table type_abonnement
(
    id   integer primary key generated always as identity,
    type type_abonnement_enum not null

);

create table genre
(
    id          integer primary key generated always as identity,
    nom         varchar(30) not null,
    description text
);

create table film
(
    id               integer primary key generated always as identity,
    titre            text      not null,
    description      text,
    duree            integer      not null,
    date_publication timestamp not null,
    age_moyen        integer
);
create table serie
(
    id               integer primary key generated always as identity,
    titre            text      not null,
    description      text,
    nbr_saison       integer   not null,
    date_publication date not null,
    age_moyen        integer
);
create table jeu
(
    id               integer primary key generated always as identity,
    titre            text      not null,
    description      text,
    date_publication date not null,
    age_moyen        integer
);
create table documentaire
(
    id               integer primary key generated always as identity,
    titre            text      not null,
    description      text,
    duree            integer      not null,
    date_publication timestamp not null
);
create table acteur
(
    id  integer primary key generated always as identity,
    nom text not null
);
create table realisateur
(
    id  integer primary key generated always as identity,
    nom text not null
);

-- Table avec cles etrangeres

create type categorie_enum as enum ('ADMIN','ENFANT','JEUNESSE');
create table profil
(
    id             integer primary key generated always as identity,
    categorie      categorie_enum not null,
    titre          varchar(20)    not null,
    date_creation  timestamp      not null default current_timestamp,
    id_utilisateur integer        not null,
    constraint fk_profil_utilisateur
        foreign key (id_utilisateur) references utilisateur (id)
);

create table abonnement
(
    id                  integer primary key generated always as identity,
    date_abonnement     timestamp not null,
    date_renouvellement timestamp not null,
    id_utilisateur      integer   not null,
    id_type_abonnement  integer   not null,
    constraint fk_abonnement_utilisateur
        foreign key (id_utilisateur) references utilisateur (id),
    constraint fk_abonnement_type_abonnement
        foreign key (id_type_abonnement) references type_abonnement (id)
);

create type type_carte_enum as enum ('VISA','MASTERCARD');
create table paiement
(
    id              integer primary key generated always as identity,
    type_carte      type_carte_enum not null,
    numero_carte    varchar(20)     not null,
    date_expiration date            not null,
    id_utilisateur  integer         not null,
    constraint fk_paiement_utilisateur
        foreign key (id_utilisateur) references utilisateur (id)
);

create table saison
(
    id          integer primary key generated always as identity,
    numero      integer not null,
    nbr_episode integer not null,
    id_serie    integer not null,
    constraint fk_saison_serie
        foreign key (id_serie) references serie (id)
);

create table episode
(
    id            integer primary key generated always as identity,
    titre         text,
    description   text,
    numero        integer not null,
    numero_saison integer not null,
    duree         integer    not null,
    id_saison     integer not null,
    constraint fk_episode_saison
        foreign key (id_saison) references saison (id)
);

-- Create des tables avec associations

--Association avec profil
create table profil_serie
(
    id_profil integer not null,
    id_serie  integer not null,
    primary key (id_serie, id_profil),
    constraint fk_ps_serie
        foreign key (id_serie) references serie (id)
            on delete cascade,
    constraint fk_ps_profil
        foreign key (id_profil) references profil (id)
            on delete cascade
);
create table profil_film
(
    id_profil integer not null,
    id_film   integer not null,
    primary key (id_profil, id_film),
    constraint fk_pf_film
        foreign key (id_film) references film (id)
            on delete cascade,
    constraint fk_pf_profil
        foreign key (id_profil) references profil (id)
            on delete cascade
);
create table profil_documentaire
(
    id_profil       integer not null,
    id_documentaire integer not null,
    primary key (id_profil, id_documentaire),
    constraint fk_pd_documentaire
        foreign key (id_documentaire) references documentaire (id)
            on delete cascade,
    constraint fk_pd_profil
        foreign key (id_profil) references profil (id)
            on delete cascade
);
create table profil_jeu
(
    id_profil integer not null,
    id_jeu    integer not null,
    primary key (id_profil, id_jeu),
    constraint fk_pj_jeu
        foreign key (id_jeu) references jeu (id)
            on delete cascade,
    constraint fk_pj_profil
        foreign key (id_profil) references profil (id)
            on delete cascade
);

--Association avec Realisateur

create table realisateur_film
(
    id_realisateur integer not null,
    id_film        integer not null,
    primary key (id_film, id_realisateur),
    constraint fk_rf_film
        foreign key (id_film) references film (id)
            on delete cascade,
    constraint fk_rf_realisateur
        foreign key (id_realisateur) references realisateur (id)
            on delete cascade
);
create table realisateur_jeu
(
    id_realisateur integer not null,
    id_jeu         integer not null,
    primary key (id_realisateur, id_jeu),
    constraint fk_rj_jeu
        foreign key (id_jeu) references jeu (id)
            on delete cascade,
    constraint fk_rj_realisateur
        foreign key (id_realisateur) references realisateur (id)
            on delete cascade
);
create table realisateur_serie
(
    id_realisateur integer not null,
    id_serie       integer not null,
    primary key (id_realisateur, id_serie),
    constraint fk_rs_serie
        foreign key (id_serie) references serie (id)
            on delete cascade,
    constraint fk_rs_realisateur
        foreign key (id_realisateur) references realisateur (id)
            on delete cascade
);
create table realisateur_documentaire
(
    id_realisateur  integer not null,
    id_documentaire integer not null,
    primary key (id_realisateur, id_documentaire),
    constraint fk_rd_documentaire
        foreign key (id_documentaire) references documentaire (id)
            on delete cascade,
    constraint fk_rd_realisateur
        foreign key (id_realisateur) references realisateur (id)
            on delete cascade
);

--Association de  Genre

create table genre_documentaire
(
    id_genre        integer not null,
    id_documentaire integer not null,
    primary key (id_documentaire, id_genre),
    constraint fk_gd_documentaire
        foreign key (id_documentaire) references documentaire (id)
            on delete cascade,
    constraint fk_gd_genre
        foreign key (id_genre) references genre (id)
            on delete cascade
);
create table genre_serie
(
    id_genre integer not null,
    id_serie integer not null,
    primary key (id_genre, id_serie),
    constraint fk_gs_serie
        foreign key (id_serie) references serie (id)
            on delete cascade,
    constraint fk_gs_genre
        foreign key (id_genre) references genre (id)
            on delete cascade
);
create table genre_film
(
    id_genre integer not null,
    id_film  integer not null,
    primary key (id_genre, id_film),
    constraint fk_gf_film
        foreign key (id_film) references film (id)
            on delete cascade,
    constraint fk_gf_genre
        foreign key (id_genre) references genre (id)
            on delete cascade
);
create table genre_jeu
(
    id_genre integer not null,
    id_jeu   integer not null,
    primary key (id_genre, id_jeu),
    constraint fk_gj_jeu
        foreign key (id_jeu) references jeu (id)
            on delete cascade,
    constraint fk_gj_genre
        foreign key (id_genre) references genre (id)
            on delete cascade
);

--Association d'acteur

create table acteur_serie
(
    id_acteur integer not null,
    id_serie  integer not null,
    primary key (id_serie, id_acteur),
    constraint fk_as_serie
        foreign key (id_serie) references serie (id)
            on delete cascade,
    constraint fk_as_acteur
        foreign key (id_acteur) references acteur (id)
            on delete cascade
);
create table acteur_film
(
    id_acteur integer not null,
    id_film   integer not null,
    primary key (id_acteur, id_film),
    constraint fk_af_film
        foreign key (id_film) references film (id)
            on delete cascade,
    constraint fk_af_acteur
        foreign key (id_acteur) references acteur (id)
            on delete cascade
);
create table acteur_documentaire
(
    id_acteur       integer not null,
    id_documentaire integer not null,
    primary key (id_acteur, id_documentaire),
    constraint fk_ad_documentaire
        foreign key (id_documentaire) references documentaire (id)
            on delete cascade,
    constraint fk_ad_acteur
        foreign key (id_acteur) references acteur (id)
            on delete cascade
);
