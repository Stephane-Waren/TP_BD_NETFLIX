set search_path to bd_netflix;

--Touver le titre et la date de creation pour les profils ave la categorie JEUNESSE
select titre, date_creation
from profil
where categorie = 'JEUNESSE';

-- Trouve les films liee  aux profils ADMIN

select p.titre, p.categorie, f.titre as titre_film, f.description as description_film, f.duree as duree
from profil p
         join profil_film pf on pf.id_profil = p.id
         join film f on f.id = pf.id_film
where p.categorie = 'ADMIN'
order by p.titre, f.titre;


--Trouver la decription de l'episode 1 de la saison 1 pour la serie Wednesday

select se.titre as serie, sa.numero as saison ,e.numero as episode, e.description as description
from episode e
    join saison sa on e.id_saison = sa.id
    join serie se on sa.id_serie = se.id
where e.numero = 1 and  sa.numero = 1 and se.titre = 'Wednesday';

--Touver tout les films,series dans lequel l'acteur Dwayne Johnson a jouer,si non ne met rien raison du join

select a.nom as nom,'Film'as type, f.titre as titre_film
from acteur a
    join acteur_film as af on af.id_acteur = a.id
    join film f on f.id = af.id_film
where a.nom = 'Dwayne Johnson'

union
select a.nom as nom,'Serie' as type, se.titre as titre_serie
from acteur a
    join acteur_serie ase on ase.id_acteur = a.id
    join serie se on se.id = ase.id_serie
where a.nom = 'Dwayne Johnson';

--Trouver tout les film de moins de 21 ans qui sont liee a un  profil jeunesse

select p.titre as nom_profil, p.categorie as categorie, f.titre as titre,f.description as description, f.age_moyen as age_moyen
from film f
    join profil_film pf on pf.id_film = f.id
    join profil p on pf.id_profil = p.id
where f.age_moyen < 21
    and p.categorie = 'JEUNESSE';

--Compter le nombre de serie dont l'age moyen est superieur a 18 ans avec un nombre de saison superieur ou egale a 2 ou joue les acteurs avec la lettre A dans leur nom
select   count(distinct se.id) as nombre_serie
from serie se
    join acteur_serie ase on ase.id_serie = se.id
    join acteur a on ase.id_acteur = a.id
where se.age_moyen > 18
    and se.nbr_saison >=2
    and a.nom ilike '%a%';


--Selectionne tout les films qui sont sorti 5 ans avant la date d'aujourdhui dont les acteurs avec la lettre 'C'

select f.titre,string_agg(a.nom,',') as acteurs,f.date_publication as date_sortie
from film f
    join acteur_film af on af.id_film = f.id
    join acteur a on a.id = af.id_acteur
where a.nom ilike '%C%'
    and f.date_publication < current_date - interval '5 year'
group by f.id,f.titre, f.date_publication
order by f.date_publication desc;


