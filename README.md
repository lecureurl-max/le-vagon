# LE VAGON

Le plus ou moins des soirées entre potes. Même univers que BLACKOUT.

## Les règles

1. À ton tour, tu choisis la longueur de ton wagon : entre 5 et 10 cartes.
2. Les cartes sont alignées. La première est retournée, les autres sont face cachée.
3. Tu dis si la carte suivante sera **plus** ou **moins** forte. On la retourne.
4. Tu as bon : tu avances d’une carte.
5. Tu as tort : tu bois autant de gorgées que la place de la carte ratée (1 pour la 2ᵉ carte, 2 pour la 3ᵉ…), puis tu repars du début avec un nouveau wagon.
6. Ton tour s’arrête quand tu arrives au bout. Puis c’est au suivant.

Version sans alcool : on compte des points de pénalité, le moins de points gagne.

## Fichiers

- `index.html` : tout le jeu.
- `manifest.webmanifest`, `sw.js`, `icons/`, `fonts/` : installation sur l’écran d’accueil et jeu hors connexion.
- Après un changement du jeu : `python3 tools/make_sw.py` (met à jour le hors connexion).
- Icônes : `node tools/make_icons.js` (à partir de `tools/icon.html`).
