# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

POINTS_OF_INTEREST_PARIS_10 = [
  {
    name: "Canal Saint-Martin (et ses passerelles)",
    description: <<~DESC.strip,
      Bienvenue au bord du mythique Canal Saint-Martin, sans doute l'endroit le plus romantique et bohème de l'Est parisien !
      Commandé par Napoléon Ier en 1802 pour approvisionner Paris en eau potable et faciliter le transport de marchandises, ce ruban d'eau long de 4,5 kilomètres relie le bassin de la Villette à la Seine.
      Flânez le long des quais de Valmy et de Jemmapes à l'ombre des marronniers centenaires et observez le ballet fascinant des écluses doubles.
      Empruntez les célèbres passerelles métalliques arquées de style Napoléon III, immortalisées au cinéma dans le film Hôtel du Nord de Marcel Carné.
      De là-haut, vous profiterez d'une vue plongeante sur les péniches colorées, les reflets de l'eau et les Parisiens assis sur les rebords en pierre à partager un verre au soleil.
      Ce décor cinématographique offre une atmosphère villageoise et décontractée unique dans la capitale, à savourer gratuitement à toute heure du jour.
    DESC
    address: "Quai de Valmy / Quai de Jemmapes, 75010 Paris",
    latitude: 48.8722,
    longitude: 2.3647,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Canal%20Saint-Martin,%20Paris%2010e.jpg"
  },
  {
    name: "Gare du Nord",
    description: <<~DESC.strip,
      Dressez la tête devant l'imposante façade néoclassique de la Gare du Nord, la plus grande gare d'Europe par son trafic et un véritable chef-d'œuvre d'architecture ferroviaire !
      Inaugurée en 1864 sur les plans de l'architecte Jacques Ignace Hittorff, sa monumentalité évoque un arc de triomphe romain dédié à la révolution industrielle.
      Observez les vingt-trois statues monumentales qui couronnent la façade : les plus grandes au sommet symbolisent Paris et les grandes capitales internationales desservies par la gare, comme Londres, Berlin, Bruxelles ou Amsterdam.
      Les statues plus modestes placées plus bas représentent quant à elles les principales villes du nord de la France.
      Prenez le temps d'admirer les immenses verrières cintrées et les colonnes ioniques en pierre de taille qui rythment cet édifice grandiose.
      Même depuis le parvis de la rue de Dunkerque, ce palais du voyage témoigne avec panache de l'âge d'or du chemin de fer au XIXe siècle.
    DESC
    address: "18 Rue de Dunkerque, 75010 Paris",
    latitude: 48.8809,
    longitude: 2.3553,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Gare%20du%20Nord,%20Paris%2010e.jpg"
  },
  {
    name: "Gare de l'Est",
    description: <<~DESC.strip,
      Au bout du boulevard de Strasbourg se dévoile la silhouette majestueuse de la Gare de l'Est, inaugurée en 1849 par Napoléon III et agrandie dans les années 1920 dans une parfaite symétrie.
      Conçue par l'architecte François-Alexandre Duquesney, sa façade principale s'organise autour d'une grande rosace centrale inspirée des cathédrales gothiques, symbole de la modernité industrielle du XIXe siècle.
      Au sommet du fronton trône une statue allégorique représentant la ville de Strasbourg, tandis que son pendant sur l'aile droite honore la ville de Verdun.
      Ce lieu est chargé d'une émotion historique intense : c'est d'ici que partirent des millions de soldats français vers le front durant la Première Guerre mondiale en août 1914.
      La perspective dégagée depuis le boulevard permet d'embrasser d'un seul regard l'harmonie de ses arcades, de ses horloges monumentales et de ses pavillons en pierre blonde.
      Une étape architecturale et historique incontournable en plein cœur du 10ème arrondissement.
    DESC
    address: "Place du 11 Novembre 1918, 75010 Paris",
    latitude: 48.8768,
    longitude: 2.3592,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Gare%20de%20l'Est,%20Paris%2010e.jpg"
  },
  {
    name: "Porte Saint-Denis",
    description: <<~DESC.strip,
      À la frontière des Grands Boulevards se dresse l'imposante Porte Saint-Denis, un arc de triomphe monumental érigé en 1672 à la gloire des victoires militaires de Louis XIV !
      Dessinée par l'architecte François Blondel à l'emplacement d'une ancienne porte de l'enceinte médiévale de Charles V, elle culmine à plus de 24 mètres de hauteur.
      Approchez-vous pour admirer la finesse remarquable de ses bas-reliefs sculptés par Michel Anguier, notamment le célèbre passage du Rhin par l'armée royale et la prise de Maastricht.
      Remarquez les deux obélisques plaqués sur les piédroits, surchargés de trophées d'armes antiques qui exaltent la puissance du Roi-Soleil.
      Ce monument marque l'entrée historique de la rue Saint-Denis, la voie royale que les souverains empruntaient lors de leur entrée solennelle dans Paris ou de leurs funérailles vers la basilique de Saint-Denis.
      Accessible librement au milieu de l'animation urbaine, elle offre une plongée spectaculaire dans le Grand Siècle français.
    DESC
    address: "Boulevard Saint-Denis, 75010 Paris",
    latitude: 48.8698,
    longitude: 2.3526,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Porte%20Saint-Denis,%20Paris%2010e.jpg"
  },
  {
    name: "Porte Saint-Martin",
    description: <<~DESC.strip,
      À quelques centaines de mètres de sa voisine se tient la Porte Saint-Martin, second arc de triomphe élevé en 1674 en l'honneur des conquêtes de Louis XIV en Franche-Comté et en Allemagne.
      Conçue par Pierre Bullet, élève de François Blondel, elle affiche une allure plus trapue et rustique que la Porte Saint-Denis, avec ses pierres à bossages vermiculés qui lui confèrent une force singulière.
      Observez les quatre grands bas-reliefs qui ornent ses façades : côté sud, la prise de Besançon et la rupture de la Triple-Alliance ; côté nord, la prise de Limbourg et la défaite des Allemands, où Louis XIV est représenté en Hercule nu coiffé d'une perruque !
      Tout autour de l'arche vibre l'un des quartiers théâtraux les plus vivants de Paris, bordé de salles historiques comme le théâtre de la Renaissance et le théâtre de la Porte Saint-Martin.
      En passant sous cette arche classée monument historique, vous marchez littéralement sur les traces de l'histoire royale et populaire de Paris.
    DESC
    address: "Boulevard Saint-Martin, 75010 Paris",
    latitude: 48.8692,
    longitude: 2.3556,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Porte%20Saint-Martin,%20Paris%2010e.jpg"
  },
  {
    name: "Passage Brady",
    description: <<~DESC.strip,
      Poussez les grilles du Passage Brady et laissez-vous transporter instantanément à des milliers de kilomètres de Paris, dans le célèbre quartier indo-pakistanais de la capitale !
      Ouvert en 1828 par le négociant Brady, ce passage couvert abrite une magnifique verrière haute et lumineuse soutenue par une fine structure métallique.
      Surnommé affectueusement « Little India », il concentre depuis les années 1970 une multitude de restaurants indiens, pakistanais, bangladais et mauriciens, ainsi que des épiceries exotiques et des boutiques de saris chatoyants.
      En déambulant sous la galerie, vos sens sont immédiatement éveillés par les effluves envoûtants de cardamome, de curry, de pain naan chaud et d'encens.
      Regardez en l'air pour admirer les anciennes ferronneries et les devantures traditionnelles en bois qui témoignent de l'architecture commerçante parisienne de la Restauration.
      Libre d'accès en journée et en soirée, cette traversée dépaysante est un concentré vivant du Paris cosmopolite et populaire.
    DESC
    address: "46 Rue du Faubourg Saint-Denis, 75010 Paris",
    latitude: 48.8712,
    longitude: 2.3551,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Passage%20Brady,%20Paris%2010e.jpg"
  },
  {
    name: "Hôtel du Nord",
    description: <<~DESC.strip,
      Arrêtez-vous au 102 quai de Jemmapes devant cette façade légendaire au charme rétro : l'Hôtel du Nord, rendu immortel par la célèbre réplique d'Arletty « Atmosphère ! Atmosphère ! Est-ce que j'ai une gueule d'atmosphère ? » !
      Construit en 1913 pour accueillir les ouvriers et mariniers du canal Saint-Martin, cet établissement a inspiré le roman d'Eugène Dabit puis le film culte de Marcel Carné sorti en 1938.
      Bien que le film ait été tourné en studio, la façade de l'hôtel a été sauvée de la démolition dans les années 1980 grâce à la mobilisation des Parisiens et inscrite aux monuments historiques.
      Admirez son enseigne vintage d'époque, ses volets en bois et sa devanture typique des bistrots parisiens de l'entre-deux-guerres face aux eaux calmes du canal.
      Même sans pousser la porte du restaurant, contempler ce monument de la culture populaire française face aux écluses offre un véritable voyage dans le Paris du réalisme poétique.
    DESC
    address: "102 Quai de Jemmapes, 75010 Paris",
    latitude: 48.8732,
    longitude: 2.3639,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/H%C3%B4tel%20du%20Nord,%20102%20quai%20de%20Jemmapes,%20Paris%2010e.jpg"
  },
  {
    name: "Église Saint-Vincent-de-Paul",
    description: <<~DESC.strip,
      Dominant la place Franz-Liszt du haut de son impressionnante rampe d'accès en fer à cheval, l'Église Saint-Vincent-de-Paul impose sa silhouette monumentale inspirée des basiliques antiques !
      Édifiée entre 1824 et 1844 par Jean-Baptiste Lepère et achevée par son gendre Jacques Ignace Hittorff, elle se distingue par son grand portique ionique à douze colonnes surmonté d'un fronton triangulaire sculpté.
      Observez les deux tours carrées qui encadrent la façade : elles ne sont pas sans rappeler celles de l'église Saint-Sulpice, donnant à l'édifice une allure noble et solennelle.
      Approchez-vous du fronton pour détailler le bas-relief de Charles-François Lebœuf-Nanteuil représentant l'apothéose de saint Vincent de Paul entouré de la Foi et de la Charité.
      Depuis le parvis surélevé, vous profitez d'une belle perspective dégagée sur la rue d'Hauteville et les immeubles bourgeois du quartier.
      Un joyau néoclassique majeur du début du XIXe siècle, à admirer librement depuis l'esplanade ou en poussant ses portes en bronze.
    DESC
    address: "Place Franz-Liszt, 75010 Paris",
    latitude: 48.8789,
    longitude: 2.3519,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/%C3%89glise%20Saint-Vincent-de-Paul,%20Paris%2010e.jpg"
  },
  {
    name: "Hôpital Saint-Louis (Cour Henri IV)",
    description: <<~DESC.strip,
      À quelques pas du canal Saint-Martin se cache l'un des ensembles architecturaux les plus remarquables et méconnus du XVIIe siècle parisien : la cour historique de l'Hôpital Saint-Louis !
      Fondé en 1607 par le roi Henri IV pour désengorger l'Hôtel-Dieu lors d'une terrible épidémie de peste, cet hôpital fut bâti sur les plans de Claude Vellefaux.
      Franchissez l'entrée pour découvrir son quadrilatère monumental, construit en briques rouges et pierres blanches de taille avec de hautes toitures d'ardoise percées de lucarnes.
      Cette esthétique harmonieuse est exactement la même que celle de la célèbre place des Vosges, édifiée à la même époque !
      Au centre de cette vaste cour arborée, le calme règne en maître, offrant un contraste saisissant avec l'effervescence des rues voisines.
      Classé monument historique, ce lieu accessible librement aux promeneurs respectueux permet d'admirer un chef-d'œuvre préservé du Paris d'Henri IV loin des foules touristiques.
    DESC
    address: "1 Avenue Claude Vellefaux, 75010 Paris",
    latitude: 48.8736,
    longitude: 2.3686,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/H%C3%B4pital%20Saint-Louis,%20Paris%2010e.jpg"
  },
  {
    name: "Marché couvert Saint-Quentin",
    description: <<~DESC.strip,
      Situé à deux pas de la gare de l'Est, le Marché couvert Saint-Quentin est le plus grand marché couvert de Paris et un magnifique témoin de l'architecture métallique du Second Empire !
      Inauguré en 1866 sous le règne de Napoléon III, ce pavillon de style Baltard déploie une élégante structure en fonte, fer forgé, briques et larges verrières qui inondent l'espace de lumière naturelle.
      Admirez depuis le boulevard Magenta ses grandes arcades vitrées surmontées d'horloges et d'ornements en fonte finement ouvragés.
      À l'intérieur comme sur ses abords immédiats, l'atmosphère est chaleureuse et gourmande : étals de fromagers, poissonniers, primeurs et traiteurs du monde entier composent un tableau vivant et coloré.
      L'entrée sous la halle est libre et gratuite, permettant d'admirer la charpente métallique aérienne tout en s'imprégnant de la vie quotidienne authentique des habitants du 10ème arrondissement.
    DESC
    address: "85 bis Boulevard de Magenta, 75010 Paris",
    latitude: 48.8765,
    longitude: 2.3547,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/March%C3%A9%20Saint-Quentin,%20Paris%2010e.jpg"
  }
]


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
    address: "Place de la Bastille, 75011 Paris",
    latitude: 48.8531,
    longitude: 2.3691,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Place%20de%20la%20Bastille,%20Paris,%20mai%202023.jpg"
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
    address: "38 Rue Saint-Maur, 75011 Paris",
    latitude: 48.8616,
    longitude: 2.3808,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Atelier%20des%20Lumi%C3%A8res%20%E2%80%93%20int%C3%A9rieur.jpg"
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
    address: "110 Rue Amelot, 75011 Paris",
    latitude: 48.8632,
    longitude: 2.3674,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cirque%20d'hiver,%20Paris%2011e,%20Southwest%20view%2020140316%201.jpg"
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
    address: "Place de la République, 75011 Paris",
    latitude: 48.8676,
    longitude: 2.3638,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Place%20de%20la%20R%C3%A9publique%20(Paris).jpg"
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
    address: "71 bis Boulevard Voltaire, 75011 Paris",
    latitude: 48.8614,
    longitude: 2.3758,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Eglise%20Saint-Ambroise%20@%20Paris%20(32341969201).jpg"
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
    address: "14 Cour Damoye, 75011 Paris",
    latitude: 48.8548,
    longitude: 2.3708,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cour%20Damoye%20-%20Paris%20XI%20(FR75)%20-%202021-06-21%20-%202.jpg"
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
    address: "26 Rue de Charonne, 75011 Paris",
    latitude: 48.8531,
    longitude: 2.3754,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Passage%20Lhomme%20-%20Paris%20XI%20(FR75)%20-%202021-05-25%20-%201.jpg"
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
    address: "50 Boulevard Voltaire, 75011 Paris",
    latitude: 48.8630,
    longitude: 2.3708,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Salle%20Spectacle%20Bataclan%20-%20Paris%20XI%20(FR75)%20-%202022-01-28%20-%203.jpg"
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
    address: "109 Rue Oberkampf, 75011 Paris",
    latitude: 48.8648,
    longitude: 2.3782,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Rue%20Oberkampf,%20Paris%2011e.jpg"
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
    address: "Cité Industrielle, 75011 Paris",
    latitude: 48.8587,
    longitude: 2.3789,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cit%C3%A9%20industrielle.JPG"
  }
]


POINTS_OF_INTEREST_PARIS_12 = [
  {
    name: "Viaduc des Arts",
    description: <<~DESC.strip,
      Longez l'avenue Daumesnil pour admirer cette prouesse d'ingénierie du XIXe siècle reconvertie en temple de l'artisanat d'art !
      Construit en 1859 pour supporter l'ancienne ligne de chemin de fer reliant la place de la Bastille à Vincennes, ce viaduc en briques rouges et pierres de taille aligne soixante-quatre arches majestueuses.
      Longtemps laissées à l'abandon après la fermeture de la voie ferrée en 1969, ces voûtes ont été magnifiquement réhabilitées dans les années 1990.
      En déambulant sous les arcades, jetez un œil à travers les grandes verrières cintrées qui ferment chaque arche : vous y verrez travailler souffleurs de verre, luthiers, ébénistes, plumassiers et restaurateurs de tableaux.
      L'architecture industrielle de l'ouvrage dialogue ici avec le savoir-faire manuel le plus raffiné de la capitale.
      Prenez le temps d'observer les détails de la maçonnerie, notamment les bossages en pierre qui rythment la façade sur plus d'un kilomètre.
      C'est une promenade architecturale et culturelle à ciel ouvert, idéale pour découvrir les métiers d'art parisiens sans avoir à pousser la porte des ateliers.
    DESC
    address: "1-129 Avenue Daumesnil, 75012 Paris",
    latitude: 48.8473,
    longitude: 2.3755,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Viaduc%20des%20Arts,%20Paris%2012e.jpg"
  },
  {
    name: "Coulée verte René-Dumont",
    description: <<~DESC.strip,
      Empruntez l'un des escaliers discrets qui bordent l'avenue Daumesnil pour vous hisser à dix mètres au-dessus du bitume, sur la toute première promenade plantée suspendue au monde !
      Inaugurée en 1993 — bien avant la célèbre High Line de New York qui s'en est directement inspirée — la Coulée verte René-Dumont s'étire sur près de 4,5 kilomètres jusqu'au bois de Vincennes.
      Vous marchez ici sur le tracé exact des anciens rails de la ligne de Vincennes, métamorphosé en un ruban de verdure luxuriant.
      Tout au long du parcours sur le viaduc, rosiers grimpants, bambous, tilleuls et lavandes bordent l'allée, offrant un contraste saisissant avec l'agitation urbaine en contrebas.
      Cette position surélevée offre des perspectives inédites sur les façades haussmanniennes, les toits de zinc parisiens et même quelques œuvres d'art contemporaines intégrées aux immeubles voisins.
      Après le jardin de Reuilly, le chemin s'enfonce dans des tranchées verdoyantes et des tunnels pittoresques au calme absolu.
      C'est une échappée bucolique incontournable et entièrement gratuite pour traverser l'est parisien au niveau de la cime des arbres.
    DESC
    address: "1 Coulée Verte René-Dumont, 75012 Paris",
    latitude: 48.8469,
    longitude: 2.3765,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Coul%C3%A9e%20verte%20Ren%C3%A9-Dumont,%20Paris%2012e.jpg"
  },
  {
    name: "Gare de Lyon (et sa Tour de l'Horloge)",
    description: <<~DESC.strip,
      Impossible de passer dans le 12ème sans lever les yeux vers l'imposante silhouette Belle Époque de la Gare de Lyon et son célèbre beffroi !
      Édifiée à l'occasion de l'Exposition universelle de 1900 par l'architecte Marius Toudoire, sa façade monumentale incarne le triomphe du chemin de fer et la porte d'entrée vers le sud de la France.
      Admirez sa tour de l'horloge haute de 67 mètres, dont les quatre cadrans mesurent chacun 6,5 mètres de diamètre — soit plus grands que ceux de Big Ben à Londres.
      De jour comme de nuit, ses aiguilles dorées scintillent au-dessus de la place Louis-Armand.
      Sur la façade principale, prenez le temps de détailler les sculptures allégoriques représentant la Navigation, la Vapeur, l'Électricité et la Mécanique, ainsi que les blasons des grandes villes desservies par la compagnie PLM.
      À l'étage, derrière les hautes fenêtres cintrées, se cache le mythique restaurant Le Train Bleu, classé monument historique.
      Même sans prendre de billet de train, le parvis offre un spectacle architectural grandiose digne d'un palais.
    DESC
    address: "Place Louis-Armand, 75012 Paris",
    latitude: 48.8448,
    longitude: 2.3735,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Paris%20Gare%20de%20Lyon%20Clock%20Tower.jpg"
  },
  {
    name: "Bercy Village (Cour Saint-Émilion)",
    description: <<~DESC.strip,
      Bienvenue au cœur de l'ancien plus grand marché vinicole du monde, transformé aujourd'hui en une promenade pavée pleine de charme : Bercy Village !
      Au XIXe siècle et jusqu'aux années 1960, les tonneaux de vin arrivaient ici par péniches sur la Seine depuis le Languedoc ou la Bourgogne avant d'être stockés dans ces immenses chais en pierre blanche.
      En arpentant la cour Saint-Émilion, vous foulez encore les anciens rails métalliques incrustés dans les pavés, sur lesquels roulaient les wagonnets chargés de barriques.
      Les quarante-deux anciens celliers aux façades de pierre calcaire, coiffés de toits en zinc et percés de lourdes portes en bois, ont été restaurés avec un soin remarquable.
      Les platanes centenaires qui bordent l'allée piétonne apportent une atmosphère de petit village méridional en plein Paris.
      Aujourd'hui animés par des boutiques, des terrasses animées et un cinéma, ces pavillons conservent intacte la mémoire ouvrière et viticole du quartier.
      Une flânerie libre et dépaysante où le patrimoine industriel se savoure à ciel ouvert.
    DESC
    address: "Cour Saint-Émilion, 75012 Paris",
    latitude: 48.8335,
    longitude: 2.3863,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Bercy%20Village%20-%20Cour%20Saint-%C3%89milion.jpg"
  },
  {
    name: "Cinémathèque française",
    description: <<~DESC.strip,
      À l'extrémité du parc de Bercy surgit un édifice déstructuré aux lignes audacieuses qui semble tout droit sorti d'un rêve : la Cinémathèque française !
      Conçu en 1994 par le célèbre architecte américano-canadien Frank Gehry — à qui l'on doit également le musée Guggenheim de Bilbao et la Fondation Louis Vuitton — ce bâtiment fut initialement pensé pour abriter l'American Center.
      Prenez le temps de tourner autour de cette sculpture habitable pour observer ses volumes asymétriques, ses pans inclinés et ses courbes en pierre calcaire blonde et en zinc.
      La lumière du soleil joue constamment sur ses façades fragmentées, donnant l'impression que l'architecture est en mouvement perpétuel, comme une pellicule de cinéma qui se déroule.
      Depuis 2005, ce chef-d'œuvre postmoderne abrite les collections légendaires d'Henri Langlois, dédiées au septième art.
      Sans même entrer voir une projection ou une exposition, la contemplation extérieure de ce manifeste architectural vaut à elle seule le déplacement dans le quartier de Bercy.
    DESC
    address: "51 Rue de Bercy, 75012 Paris",
    latitude: 48.8373,
    longitude: 2.3824,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Cin%C3%A9math%C3%A8que%20fran%C3%A7aise,%20Paris%2012e.jpg"
  },
  {
    name: "Rue Crémieux",
    description: <<~DESC.strip,
      À deux pas de l'agitation de la gare de Lyon se cache la rue la plus photogénique et colorée de la capitale : la célèbre rue Crémieux !
      Ouverte en 1865 et longue de seulement 144 mètres, cette voie piétonne pavée fut conçue à l'origine pour loger des ouvriers dans de petites maisons mitoyennes de deux étages d'inspiration anglaise.
      Aujourd'hui, ses façades peintes dans des tons pastel éclatants — rose bonbon, bleu azur, vert menthe, jaune citron ou lavande — lui donnent des allures de Notting Hill ou de village méditerranéen.
      Regardez de plus près les détails qui ornent les murs : trompe-l'œil poétiques, volets en bois colorés, pots de fleurs foisonnants et même quelques chats endormis sur les rebords de fenêtres.
      En la parcourant, gardez à l'esprit qu'il s'agit d'une rue résidentielle paisible : prenez le temps d'admirer ce décor enchanteur dans le calme et le respect de ses habitants.
      C'est une parenthèse hors du temps, libre d'accès, qui tranche radicalement avec la pierre haussmannienne traditionnelle de Paris.
    DESC
    address: "Rue Crémieux, 75012 Paris",
    latitude: 48.8467,
    longitude: 2.3711,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Rue%20Cr%C3%A9mieux,%20Paris%2012e.jpg"
  },
  {
    name: "Marché d'Aligre (et la Place d'Aligre)",
    description: <<~DESC.strip,
      Plongez dans le ventre populaire et gourmand de l'Est parisien en rejoignant la place d'Aligre et sa halle couverte historique !
      Créé en 1779 sous le règne de Louis XVI à l'emplacement des jardins de l'ancienne abbaye Saint-Antoine-des-Champs, ce marché est l'un des plus anciens et vivants de Paris.
      Admirez d'abord la belle halle Beauvau, construite en 1843 dans un style Baltard mêlant charpente métallique, briques et larges verrières.
      Tout autour de la place s'étirent les étals colorés du marché découvert, où l'accent chantant des primeurs résonne toute la matinée dans une ambiance chaleureuse et cosmopolite.
      Au centre de la place, ne manquez pas les brocanteurs à ciel ouvert qui déballent chaque jour objets anciens, livres jaunis et curiosités vintage.
      C'est un spectacle permanent, authentique et bruyant, où se croisent chefs étoilés, habitants du quartier et curieux de passage.
      Vous n'avez rien besoin d'acheter pour profiter de cette atmosphère unique qui incarne l'âme populaire du faubourg Saint-Antoine.
    DESC
    address: "Place d'Aligre, 75012 Paris",
    latitude: 48.8491,
    longitude: 2.3782,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/March%C3%A9%20Beauvau,%20place%20d'Aligre,%20Paris%2012e.jpg"
  },
  {
    name: "Palais de la Porte Dorée",
    description: <<~DESC.strip,
      Face au bois de Vincennes se dresse un chef-d'œuvre absolu de l'architecture Art déco des années 1930 : le monumental Palais de la Porte Dorée !
      Édifié par l'architecte Albert Laprade pour l'Exposition coloniale internationale de 1931, ce bâtiment impressionne d'emblée par sa façade longue de 90 mètres, entièrement recouverte d'un gigantesque bas-relief sculpté par Alfred Janniot.
      Approchez-vous du parvis pour détailler cette tapisserie de pierre monumentale : elle illustre avec une finesse extraordinaire la faune, la flore et les richesses des anciens territoires d'outre-mer d'Asie, d'Afrique, d'Océanie et d'Amérique.
      Remarquez également les hautes grilles en fer forgé réalisées par Raymond Subes et la colonnade élancée qui soutient le toit-terrasse.
      Aujourd'hui siège du Musée national de l'histoire de l'immigration et de l'Aquarium tropical, le palais offre dès l'extérieur une leçon magistrale d'histoire et de sculpture monumentale.
      La contemplation de sa façade dorée au soleil couchant est un spectacle gratuit et inoubliable.
    DESC
    address: "293 Avenue Daumesnil, 75012 Paris",
    latitude: 48.8351,
    longitude: 2.4093,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Palais%20de%20la%20Porte%20Dor%C3%A9e,%20Paris%2012e.jpg"
  },
  {
    name: "Château de Vincennes (et la Sainte-Chapelle)",
    description: <<~DESC.strip,
      À l'orée du bois de Vincennes s'élève la plus vaste forteresse royale subsistante en France : le majestueux Château de Vincennes !
      Au cœur de cette enceinte fortifiée flanquée de tours médiévales domine son donjon haut de 50 mètres, achevé au XIVe siècle sous le règne de Charles V, ce qui en fait le plus haut donjon médiéval d'Europe.
      Même depuis l'extérieur des douves profondes, sa silhouette massive et ses mâchicoulis imposants impressionnent par leur puissance défensive.
      L'accès à la cour royale est libre et gratuit, vous permettant d'admirer de près la finesse gothique flamboyant de sa Sainte-Chapelle, commencée en 1379 sur le modèle de celle de l'île de la Cité.
      De l'autre côté de la cour se dressent les pavillons classiques du Roi et de la Reine, dessinés par Louis Le Vau au XVIIe siècle pour le jeune Louis XIV.
      Résidence royale avant Versailles, puis prison d'État où furent enfermés Diderot, Mirabeau et le marquis de Sade, ce site offre un condensé saisissant de mille ans d'histoire de France à ciel ouvert.
    DESC
    address: "Avenue de Paris, 94300 Vincennes (Accès Paris 12e)",
    latitude: 48.8427,
    longitude: 2.4358,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Ch%C3%A2teau%20de%20Vincennes%20-%20Donjon.jpg"
  },
  {
    name: "Lac Daumesnil (Bois de Vincennes)",
    description: <<~DESC.strip,
      Pour terminer cette découverte du 12ème arrondissement au grand air, rejoignez les rives paisibles du lac Daumesnil, le plus grand des quatre lacs artificiels du bois de Vincennes !
      Aménagé sous le Second Empire par l'ingénieur Jean-Charles Alphand à la demande de Napoléon III, ce plan d'eau de douze hectares est entouré d'arbres centenaires et de pelouses verdoyantes.
      Empruntez les ponts suspendus en pierre et en métal qui relient la rive aux deux îles boisées au centre du lac : l'île de Reuilly et l'île de Bercy.
      Sur l'île de Reuilly, vous découvrirez l'emblématique kiosque romantique en pierre sculptée, baptisé « Temple de l'Amour », posé sur un promontoire rocheux au-dessus d'une grotte artificielle.
      Au fil de votre promenade le long des berges, vous croiserez cygnes, canards, oies bernaches et barques glissant doucement sur l'eau.
      C'est un havre de paix champêtre et entièrement gratuit, idéal pour respirer loin du tumulte urbain tout en admirant l'art des jardins paysagers parisiens du XIXe siècle.
    DESC
    address: "Route de Ceinture du Lac Daumesnil, 75012 Paris",
    latitude: 48.8317,
    longitude: 2.4139,
    image_url: "https://commons.wikimedia.org/wiki/Special:FilePath/Lac%20Daumesnil%20et%20temple%20romantique.jpg"
  }
]



Point.destroy_all

POINTS_OF_INTEREST_PARIS_10.each do |poi|
  highlight = Point.new(name: poi[:name], description: poi[:description], address: poi[:address], latitude: poi[:latitude], longitude: poi[:longitude], image_url: poi[:image_url], kind: "highlight")
  highlight.save!
end

POINTS_OF_INTEREST_PARIS_11.each do |poi|
  highlight = Point.new(name: poi[:name], description: poi[:description], address: poi[:address], latitude: poi[:latitude], longitude: poi[:longitude], image_url: poi[:image_url], kind: "highlight")
  highlight.save!
end

POINTS_OF_INTEREST_PARIS_12.each do |poi|
  highlight = Point.new(name: poi[:name], description: poi[:description], address: poi[:address], latitude: poi[:latitude], longitude: poi[:longitude], image_url: poi[:image_url], kind: "highlight")
  highlight.save!
end



# highlight = Point.new(name: poi[name], description: poi[description], address: poi[address], latitude: poi[latitude], longitude: poi[longitude], image_url: poi[image_url])
#  highlight = Point.new(name: poi.name, description: poi.description, address: poi.address, latitude: poi.latitude, longitude: poi.longitude, image_url: poi.image_url)
