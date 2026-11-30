# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Points.destroy_all

POINTS_OF_INTEREST_PARIS_11.each do |POI|
  

POINTS_OF_INTEREST_PARIS_11 = [
  {
    name: "Place de la Bastille",
    description: <<~DESC.strip,
      Bienvenue sur la mythique Place de la Bastille, véritable cœur battant de l'Est parisien et symbole universel de la Révolution française !
      Ici se dressait autrefois la redoutable forteresse médiévale prise d'assaut le 14 juillet 1789, dont le tracé au sol est encore subtilement marqué par des pavés distincts.
      Levez les yeux vers le centre de la place : vous y admirerez la majestueuse Colonne de Juillet, surmontée du célèbre Génie de la Liberté en bronze doré qui semble prêt à s'envoler.
      Contrairement à une idée reçue, cette colonne ne commémore pas 1789, mais les « Trois Glorieuses », ces journées révolutionnaires de juillet 1830.
      À ses pieds reposent d'ailleurs les dépouilles des citoyens tombés lors de ces combats pour la liberté.
      En faisant le tour du terre-plein récemment réaménagé en promenade piétonne, vous profiterez d'une vue imprenable sur l'Opéra Bastille à l'architecture moderne et sur le port de plaisance de l'Arsenal.
      C'est un carrefour vivant où l'histoire s'entrechoque avec l'effervescence des cafés parisiens et des grandes manifestations citoyennes.
      Prenez le temps d'observer les bas-reliefs de la colonne, notamment le lion sculpté par Antoine-Louis Barye, véritable chef-d'œuvre animalier.
      Flâner autour de cette place, c'est ressentir le pouls politique et populaire de Paris à ciel ouvert, sans avoir besoin de franchir la moindre porte.
    DESC
    Address: "Place de la Bastille, 75011 Paris",
    Latitude: 48.8531,
    Longitude: 2.3691,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Place%20de%20la%20Bastille,%20Paris,%20mai%202023.jpg"
  },
  {
    name: "Atelier des Lumières",
    description: <<~DESC.strip,
      Nous voici au 38 rue Saint-Maur, devant l'un des lieux culturels les plus fascinants du quartier, niché dans une ancienne fonderie du XIXe siècle.
      Fondée en 1835 par les frères Plichon, cette fonderie de fer produisait jadis des pièces métalliques pour les chemins de fer et la marine avant de fermer ses portes en 2000.
      En observant sa façade industrielle sobre en briques et en pierre, difficile d'imaginer la magie numérique qui opère derrière ces murs !
      Depuis 2018, l'édifice abrite le tout premier centre d'art numérique de Paris, où des chefs-d'œuvre de l'histoire de l'art sont projetés du sol au plafond sur des murs de dix mètres de haut.
      Même depuis la rue, ce bâtiment témoigne parfaitement du passé ouvrier et métallurgique qui a forgé l'identité du 11ème arrondissement.
      Remarquez les larges accès pensés autrefois pour le passage des charrettes chargées de fonte et d'acier.
      La rue Saint-Maur autour de vous a su conserver cet esprit d'atelier, mêlant aujourd'hui artisans contemporains, galeries indépendantes et adresses gourmandes.
      C'est une étape incontournable pour comprendre comment Paris réinvente son patrimoine industriel sans jamais en effacer la mémoire architecturale.
    DESC
    Address: "38 Rue Saint-Maur, 75011 Paris",
    Latitude: 48.8616,
    Longitude: 2.3808,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Atelier%20des%20Lumi%C3%A8res%20%E2%80%93%20int%C3%A9rieur.jpg"
  },
  {
    name: "Cirque d'Hiver Bouglione",
    description: <<~DESC.strip,
      Admirez ce joyau architectural unique en Europe : le Cirque d'Hiver Bouglione, inauguré en 1852 sous le nom de Cirque Napoléon !
      Conçu par le célèbre architecte Jacques Ignace Hittorff, à qui l'on doit également la Gare du Nord et l'aménagement de la place de la Concorde, cet édifice est un polygone de vingt côtés.
      Prenez quelques minutes pour en faire le tour extérieur et détailler sa façade néoclassique richement ornée.
      Vous y découvrirez d'élégantes colonnes corinthiennes, une frise sculptée représentant des cavalcades antiques et des bas-reliefs signés James Pradier.
      Le bâtiment semble tout droit sorti du Second Empire, époque fastueuse où le tout-Paris venait applaudir acrobates et écuyers.
      C'est d'ailleurs sous cette coupole que l'acrobate Jules Léotard inventa le trapèze volant en 1859, laissant son nom au célèbre justaucorps !
      Depuis 1934, la légendaire famille Bouglione veille sur ce temple du spectacle vivant, classé monument historique.
      Rien que la contemplation de sa rotonde majestueuse depuis la rue Amelot ou le boulevard des Filles-du-Calvaire vaut largement le détour.
    DESC
    Address: "110 Rue Amelot, 75011 Paris",
    Latitude: 48.8632,
    Longitude: 2.3674,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cirque%20d'hiver,%20Paris%2011e,%20Southwest%20view%2020140316%201.jpg"
  },
  {
    name: "Place de la République",
    description: <<~DESC.strip,
      À la croisée des 3ème, 10ème et 11ème arrondissements s'étend l'immense Place de la République, l'une des esplanades les plus emblématiques de la capitale.
      Au centre trône la monumentale statue en bronze de Marianne, haute de près de dix mètres, coiffée de son bonnet phrygien et brandissant un rameau d'olivier en signe de paix.
      Inaugurée en 1883 et sculptée par les frères Morice, elle repose sur un piédestal en pierre entouré de trois statues allégoriques : la Liberté, l'Égalité et la Fraternité.
      Approchez-vous du socle pour admirer les douze hauts-reliefs en bronze qui retracent les grandes dates de l'histoire républicaine française, du Serment du Jeu de paume à l'instauration du 14 Juillet.
      À ses pieds veille un imposant lion en bronze, symbole du suffrage universel.
      Transformée en un vaste espace piétonnier agrémenté de miroirs d'eau et d'arbres, la place est aujourd'hui un lieu de rencontre prisé des skateurs, des promeneurs et des artistes de rue.
      Elle incarne le forum moderne de Paris, un lieu ouvert où les Parisiens se rassemblent spontanément pour célébrer, débattre ou simplement profiter du soleil.
    DESC
    Address: "Place de la République, 75011 Paris",
    Latitude: 48.8676,
    Longitude: 2.3638,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Place%20de%20la%20R%C3%A9publique%20(Paris).jpg"
  },
  {
    name: "Église Saint-Ambroise",
    description: <<~DESC.strip,
      En remontant le large boulevard Voltaire percé sous le Second Empire, impossible de manquer la silhouette élancée de l'Église Saint-Ambroise et ses deux flèches culminant à près de 70 mètres.
      Édifiée entre 1863 et 1868 par l'architecte Théodore Ballu — célèbre pour avoir reconstruit l'Hôtel de Ville de Paris — elle déploie un style éclectique mêlant harmonieusement influences romanes, gothiques et Renaissance.
      Prenez le temps d'observer son porche monumental à trois arcades, surmonté d'une superbe rosace et d'une galerie d'arcatures finement ciselées.
      Cette église est intimement liée à l'histoire dramatique de la Commune de Paris en 1871, durant laquelle elle servit de dépôt de munitions et de lieu de réunion pour les clubs révolutionnaires.
      Le square verdoyant qui borde l'édifice offre un recul idéal pour apprécier l'équilibre de ses proportions et la finesse de ses clochers octogonaux.
      Que vous choisissiez de pousser ses lourdes portes pour admirer ses vitraux ou simplement de la contempler depuis le parvis, elle constitue un repère architectural majeur du quartier.
    DESC
    Address: "71 bis Boulevard Voltaire, 75011 Paris",
    Latitude: 48.8614,
    Longitude: 2.3758,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Eglise%20Saint-Ambroise%20@%20Paris%20(32341969201).jpg"
  },
  {
    name: "Cour Damoye",
    description: <<~DESC.strip,
      À deux pas de l'agitation de la Bastille se cache l'un des secrets les mieux gardés du 11ème arrondissement : la délicieuse Cour Damoye.
      Franchissez sa grille discrète et vous voilà transporté hors du temps, dans une ruelle pavée piétonne bordée de verdure et de plantes grimpantes.
      Ouverte au début du XIXe siècle sur l'emplacement d'un ancien couvent, cette cour tient son nom de Pierre Damoye, un riche marchand qui fit construire ces bâtiments pour abriter des ateliers d'artisans.
      Pendant des décennies, on y entendait le bruit des marteaux et des scies des ébénistes, ferrailleurs et chiffonniers du faubourg Saint-Antoine.
      Aujourd'hui, les anciens ateliers ont été réhabilités avec goût en lofts, galeries d'art, agences d'architecture et cafés paisibles, tout en préservant les verrières et les poutres d'origine.
      Le silence qui y règne contraste de manière saisissante avec le vacarme des boulevards voisins.
      C'est l'endroit rêvé pour une flânerie contemplative au cœur du Paris artisanal et bucolique, libre d'accès en journée.
    DESC
    Address: "14 Cour Damoye, 75011 Paris",
    Latitude: 48.8548,
    Longitude: 2.3708,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cour%20Damoye%20-%20Paris%20XI%20(FR75)%20-%202021-06-21%20-%202.jpg"
  },
  {
    name: "Passage Lhomme",
    description: <<~DESC.strip,
      Voici un autre trésor caché du quartier de Charonne : le Passage Lhomme, une allée pavée pleine de charme qui relie la rue de Charonne à l'avenue Ledru-Rollin.
      Créé au milieu du XIXe siècle, ce passage incarne à merveille l'âme du faubourg Saint-Antoine, haut lieu historique de l'ameublement et de l'ébénisterie parisienne.
      En arpentant ses pavés anciens, admirez l'architecture typique des anciens immeubles-ateliers avec leurs façades en brique rouge, leurs escaliers extérieurs en bois ou en métal et leurs grandes fenêtres d'atelier.
      Jadis, les charrettes acheminaient ici les bois précieux destinés aux maîtres ébénistes qui fabriquaient les meubles des plus grandes demeures d'Europe.
      Aujourd'hui encore, plusieurs artisans d'art, restaurateurs de meubles, doreurs et créateurs perpétuent ce savoir-faire derrière les vitrines patinées par le temps.
      Baigné de calme et ponctué de jardinières fleuries installées par les habitants, ce passage offre une parenthèse authentique et poétique loin des circuits touristiques classiques.
    DESC
    Address: "26 Rue de Charonne, 75011 Paris",
    Latitude: 48.8531,
    Longitude: 2.3754,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Passage%20Lhomme%20-%20Paris%20XI%20(FR75)%20-%202021-05-25%20-%201.jpg"
  },
  {
    name: "Bataclan",
    description: <<~DESC.strip,
      Arrêtons-nous devant le 50 boulevard Voltaire pour contempler la façade singulière et haute en couleur du Bataclan, l'une des salles de spectacle les plus mythiques de Paris.
      Construit en 1864 par l'architecte Charles Duval, ce café-concert fut baptisé en référence à « Ba-ta-clan », une célèbre opérette chinoise composée par Jacques Offenbach.
      Regardez attentivement son architecture originale : la façade affiche fièrement un style chinoisant exotique, très en vogue sous le Second Empire, avec ses couleurs vives et ses motifs orientaux.
      Bien que sa toiture en pagode d'origine ait disparu lors de transformations au XXe siècle, l'édifice a retrouvé ses teintes éclatantes lors d'une restauration fidèle en 2006.
      De Maurice Chevalier à Edith Piaf, en passant par les plus grandes légendes du rock international comme Lou Reed ou Jeff Buckley, toutes les générations d'artistes ont foulé ses planches.
      Classé monument historique, le Bataclan demeure aussi un lieu de mémoire et de résilience profondément ancré dans le cœur des Parisiens et des amoureux de musique.
    DESC
    Address: "50 Boulevard Voltaire, 75011 Paris",
    Latitude: 48.8630,
    Longitude: 2.3708,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Salle%20Spectacle%20Bataclan%20-%20Paris%20XI%20(FR75)%20-%202022-01-28%20-%203.jpg"
  },
  {
    name: "Café Charbon",
    description: <<~DESC.strip,
      Bienvenue rue Oberkampf, l'artère la plus animée et bohème du 11ème arrondissement, devant l'institution du quartier : le légendaire Café Charbon !
      Fondé à la fin du XIXe siècle, à l'époque où le quartier abritait de nombreux bougnats — ces marchands de charbon et de vin originaires d'Auvergne — cet établissement a su traverser les époques avec panache.
      Même depuis le trottoir, jetez un œil à travers ses grandes baies vitrées pour admirer son décor Belle Époque miraculeusement préservé.
      Vous y apercevrez d'immenses miroirs piqués par le temps, des boiseries sculptées, des fresques murales délicates et de somptueux lustres anciens qui brillent à la tombée de la nuit.
      C'est ce lieu qui a lancé dans les années 1990 le renouveau festif et branché de la rue Oberkampf, attirant artistes, musiciens et noctambules du monde entier.
      Sa terrasse animée à toute heure du jour et de la nuit offre un poste d'observation privilégié sur la vie parisienne authentique, joyeuse et cosmopolite.
    DESC
    Address: "109 Rue Oberkampf, 75011 Paris",
    Latitude: 48.8648,
    Longitude: 2.3782,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Rue%20Oberkampf,%20Paris%2011e.jpg"
  },
  {
    name: "Cité Industrielle",
    description: <<~DESC.strip,
      Pour clore cette balade, engouffrez-vous dans la Cité Industrielle, une voie privée pittoresque située entre la rue de la Roquette et le boulevard Voltaire.
      Créée vers 1840, cette cité ouvrière et artisanale constitue un témoignage rare et précieux de l'architecture industrielle parisienne du XIXe siècle.
      En marchant le long de cette allée calme, levez les yeux vers ces étonnants bâtiments en pans de bois, briques et métal, dotés de passerelles extérieures et de larges verrières d'atelier.
      À l'origine, elle abritait des manufactures de papiers peints, des ateliers de mécanique et des fonderies de cuivre qui faisaient vivre des centaines d'ouvriers du quartier.
      Aujourd'hui reconvertis en ateliers d'artistes, studios de création et logements atypiques, ces édifices ont conservé tout leur cachet brut et authentique.
      Loin des grands monuments touristiques, la Cité Industrielle révèle le visage secret du 11ème arrondissement : celui d'un Paris populaire, créatif et résolument tourné vers le savoir-faire.
    DESC
    Address: "Cité Industrielle, 75011 Paris",
    Latitude: 48.8587,
    Longitude: 2.3789,
    Image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cit%C3%A9%20industrielle.JPG"
  }
]
