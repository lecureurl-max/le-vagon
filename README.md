# LE VAGON

Le plus ou moins des soirées entre potes. Même univers que BLACKOUT.

**Jouer : https://lecureurl-max.github.io/le-vagon/** (sur iPhone : Partager puis « Sur l’écran d’accueil » pour l’avoir comme une appli).

## Les règles

1. À ton tour, tu choisis la longueur de ton wagon : entre 5 et 10 cartes.
2. Les cartes du wagon sont alignées. La première est retournée, les autres sont face cachée.
3. Tu dis si la carte que tu vas **piocher** sera **plus** ou **moins** forte que la carte du wagon. On la pioche et on la pose dessus.
4. Tu as bon : tu passes à la carte suivante du wagon, on la retourne, et tu recommences.
5. Tu as tort : tu bois 1 gorgée (1 point sans alcool), toujours, puis tu repars du début. Les cartes piochées restent posées sur le wagon.
6. Ton tour s’arrête quand tu arrives au bout. Puis c’est au suivant.

Version sans alcool : on compte des points de pénalité, le moins de points gagne.

## L’appli

Construite comme BLACKOUT :

- **Jouer** : les joueurs, et quatre modes. **Classique** (chacun choisit son wagon de 5 à 10 cartes), **Express** (5 cartes pour tout le monde), **Cartes bonus** (le Classique avec des cartes spéciales, voir plus bas) et **Rouge ou noir** (comme le Classique, avec un pari libre sur la couleur de la carte piochée : bonne couleur, tu distribues des gorgées ; mauvaise, tu en bois autant de plus ; le pari se règle de 1 à 5).
- **En ligne** (bouton *Sur ce téléphone / En ligne* en haut de Jouer, comme dans BLACKOUT) : une page à part, chacun sur son téléphone (2 à 8). Même présentation que *Sur ce téléphone* : en haut, **Rejoindre** (avec le code à 4 lettres de l’hôte), puis les deux modes en grandes tuiles avec leurs cartes. Toucher un mode ouvre sa fiche (les étapes en images, la fin de la course expliquée, le nombre de cartes en grosses touches) et le bouton **Créer le salon**. Les modes : **Marathon** (tout le monde va au bout, le dernier boit un cul-sec ; une fois ton wagon fini, tu regardes les wagons des autres en direct) ou **Sprint** (dès que quelqu’un finit, c’est fini : les autres boivent 1 gorgée par carte qu’il leur restait). Le premier qui finit son wagon gagne.
- **Réglages de partie** (quand on touche un mode) : la règle en 3 étapes illustrées (le wagon, plus ou moins, raté = 1 gorgée), « Qui joue ? », puis chaque réglage posé comme une question avec deux grosses tuiles et un exemple en cartes : « Tu pioches la même valeur ? » (C’est raté / Ça passe) et « L’As, il vaut… » (Le plus fort / Le plus faible), plus le pari couleur en Rouge ou noir. Les mêmes questions sont dans les Réglages.
- **Écran de jeu** : les **cartes du wagon en grand** sur le tapis (jusqu’à 4 par rangée) : celles déjà passées restent lisibles avec un ✓ vert, la carte à battre est surélevée et brille en or, les autres sont retournées. En haut du tapis, « Carte X / N » et la pioche avec le nombre de cartes restantes ; la carte piochée vole de la pioche jusqu’à sa place. En bas, deux gros boutons **Plus / Moins que le X**. Une version compacte s’affiche sur les petits téléphones.
- **Stats** : wagons traversés, gorgées bues, plus gros raté, sans-faute, classement des joueurs et dernières manches. Séparées avec et sans alcool, gardées sur le téléphone.
- **Collection** : 14 dos de cartes, 14 tapis (la couleur de la table), 12 couleurs d’avatar et 17 fonds animés (néon, casino, synthwave, champagne, aurore, feux d’artifice… et le **Train de nuit**, exclusif au Vagon : le paysage défile derrière la vitre), débloqués en montant de niveau, comme dans BLACKOUT.
- **Règles** : comment on joue, les modes et les réglages.
- **Mode Cartes bonus** (un mode à part, seulement sur ce téléphone) : 💀 la Dame de pique maudit tout le monde (2 gorgées chacun), 👑 le Roi de cœur fait distribuer 3 gorgées, 🃏 un joker par wagon annule un raté.
- **Profil** : ton pseudo, ta photo ou ta couleur, ton niveau et ton titre (de « Sans billet » à « Légende du Vagon »). 60 niveaux : l’XP demandée double au début (30, 60, 120, 240) puis augmente de 15 à chaque niveau, et chaque niveau donne **un cadeau** (dos de cartes, tapis, fond, couleur d’avatar ou titre), jamais deux en même temps, les prochains paliers, les succès et tes stats perso. Tu es toujours le joueur 1 et c’est toi qui gagnes l’XP.
- **Réglages** (bouton ⚙ en haut de l’accueil et du profil) : version, carte égale, As, vibrations, remise à zéro.
- **Social** (onglet de la barre du bas, comme dans BLACKOUT, il faut un compte) : ton code ami à copier ou partager, ajouter un pote avec son code, demandes reçues (accepter / refuser), qui est en ligne maintenant, la liste d’amis, les messages privés avec réactions rapides et « Lu », le profil d’un ami, retirer / bloquer / signaler. C’est le **même réseau que BLACKOUT** : mêmes amis, même code ami, mêmes conversations, et tes amis voient « Sur LE VAGON » quand tu joues ici. Dans un salon en ligne, l’hôte peut **inviter ses amis** d’un geste : l’ami reçoit une carte « Rejoindre le salon » dans la conversation (dans BLACKOUT, il la voit comme un message avec le lien). Une invitation BLACKOUT reçue ici ouvre BLACKOUT.
- **Classement** (dans Social) : le plus de wagons traversés **sans boire**, avec une catégorie par taille de wagon (5, 6, 7, 8, 9 ou 10 cartes), en 🌍 mondial ou 👥 entre amis : podium, ta position et le top 100. Tout le monde peut le voir ; il faut un compte pour y apparaître. Sur le serveur, il utilise la table `vagon_scores` : coller une fois `tools/supabase-vagon.sql` dans Supabase → SQL Editor → Run. Tant que ce n’est pas fait, l’onglet affiche « Le classement arrive bientôt » et les wagons sont quand même comptés sur le téléphone.
- **Lien vers BLACKOUT** tout en bas du Profil (et BLACKOUT a un lien vers LE VAGON en bas du sien).
- **Compte** (en bas du Profil, comme dans BLACKOUT) : on crée un compte avec son e-mail et un mot de passe pour retrouver son niveau, sa collection et ses stats sur n’importe quel téléphone. C’est le même compte que BLACKOUT (même serveur Supabase) : un compte BLACKOUT marche aussi ici. La progression du Vagon est rangée dans les données du compte (sans la photo), sans table à créer ; à la connexion, on garde la progression la plus avancée.
- Au premier lancement, un écran **« Avant de jouer »** rappelle les risques liés à l’alcool (modération, personne n’est obligé de boire, pas de volant, grossesse, Alcool Info Service) et il faut cocher la case avant de jouer. Ensuite, on choisit avec ou sans alcool et on entre son pseudo.

## Fichiers

- `index.html` : tout le jeu.
- `lib/peerjs.min.js` : [PeerJS](https://peerjs.com) 1.5.5 (licence MIT, `lib/peerjs-LICENSE`), pour relier les téléphones en mode en ligne. La connexion se fait de téléphone à téléphone, le serveur public de PeerJS sert juste à les mettre en relation.
- Tester le mode en ligne en local : lancer un serveur `peer` et ouvrir `index.html?peer=127.0.0.1:9000`.
- `lib/supabase.js` : client [Supabase](https://github.com/supabase/supabase-js) (licence MIT, `lib/supabase-LICENSE`), chargé seulement pour le compte.
- `manifest.webmanifest`, `sw.js`, `icons/`, `fonts/` : installation sur l’écran d’accueil et jeu hors connexion.
- Après un changement du jeu : `python3 tools/make_sw.py` (met à jour le hors connexion).
- Icônes : `node tools/make_icons.js` (à partir de `tools/icon.html`).
