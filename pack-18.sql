-- Importer uniquement après suppression volontaire des anciennes énigmes.
-- Ne modifie rien si la table riddles contient déjà des lignes.
WITH pack(title,question,answer,hint,kind,position,points) AS (VALUES
('Le rendez-vous','Au centre de Los Santos, une place porte le nom d’une légion. Quel est son nom ?','legion square','Une place au pied des gratte-ciel.','text',1,10),
('La lettre du port','Déchiffrez GHO SHUUR. Décalez chaque lettre de 3 vers la gauche.','del perro','La roue de César vous aidera.','wheel',2,10),
('La jetée des amoureux','Face à l’océan, une grande roue tourne sans avancer. Quel manège voyez-vous ?','grande roue','Rendez-vous sur la jetée de Del Perro.','text',3,10),
('Souvenir sur la jetée','Prenez une photo de votre duo avec la grande roue en arrière-plan.','','Gardez la roue visible.','photo',4,20),
('La transmission','Décodez ce message : ...- . ... .--. ..- -.-. -.-. ..','vespucci','Utilisez la table Morse.','morse',5,10),
('Les symboles du cœur','Traduisez ces symboles avec la légende : ♡ ☀ ♜ ☂ ★','amour','Chaque symbole représente une lettre.','symbols',6,10),
('Le miroir','Lisez à l’envers : krap rorriM','mirror park','Partez de la dernière lettre.','mirror',7,10),
('Le jardin secret','À Mirror Park, photographiez votre duo près du lac.','','Le lac se trouve à l’est de la ville.','photo',8,20),
('Les lettres géantes','Déchiffrez YLQHZRRG avec un décalage de 3 vers la gauche.','vinewood','Les lettres dominent la ville.','wheel',9,10),
('Le nom en morceaux','Reconstituez le nom du quartier : WO / VINE / OD','vinewood','Le premier fragment est VINE.','puzzle',10,10),
('Sous les étoiles','Sur les hauteurs, quel bâtiment au dôme observe le ciel ?','observatoire','Cherchez le bâtiment aux coupoles.','text',11,10),
('Les étoiles à deux','Prenez une photo devant le dôme de l’observatoire.','','Le dôme doit être visible.','photo',12,20),
('Les initiales','Lisez les initiales : Rêves, Oiseaux, Soleil, Étoiles.','rose','Une fleur romantique.','hidden',13,10),
('Le cadenas','Additionnez 1200 et 34 pour ouvrir le cadenas.','1234','Le code comporte quatre chiffres.','lock',14,10),
('Le désert','Déchiffrez VDQGB avec un décalage de 3 vers la gauche.','sandy','Une petite ville du désert.','wheel',15,10),
('La radio du désert','Décodez ... .- -. -.. -.--','sandy','Cinq lettres.','morse',16,10),
('Le souvenir du désert','Photographiez votre duo à Sandy Shores devant un paysage du désert.','','Choisissez un point de vue ensemble.','photo',17,20),
('La dernière promesse','Quel mot anglais de quatre lettres signifie amour ?','love','Il ouvre la dernière enveloppe.','text',18,10)
) INSERT INTO riddles(title,question,answer,hint,kind,position,points) SELECT * FROM pack WHERE NOT EXISTS (SELECT 1 FROM riddles);
