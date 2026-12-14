# Muscu : app de salle de sport (Android)

App 100 % hors ligne : programmes et supersets, minuteur de repos, charges, explications et schémas animés des exos, courbes de progression, poids et mensurations, profils, sauvegarde.

- `www/index.html` : toute l'app (HTML/CSS/JS). C'est le seul fichier à modifier.
- `.github/workflows/build-apk.yml` : GitHub fabrique l'APK à chaque push.
- `scripts/prepare-android.sh` : vibreur, numéro de version, clé de signature.

## Tester sur le Mac
Glisse `www/index.html` dans Chrome. Les données de test restent dans Chrome, elles n'iront pas sur le téléphone.

## Obtenir l'APK
1. Pousse le dossier sur GitHub (VS Code > Source Control > Publish to GitHub).
2. Ajoute le secret `DEBUG_KEYSTORE_BASE64` dans le repo : Settings > Secrets and variables > Actions.
3. Onglet **Actions** : attends que le build soit vert (5 à 10 min).
4. Sur le téléphone, ouvre `https://github.com/Loic-74/muscu/releases/latest` et installe `Muscu.apk`.

## Mettre à jour l'app
1. Dans l'app : Profil > Sauvegarder.
2. Modifie, commit et push.
3. Installe le nouvel APK par-dessus. Les données sont gardées, parce que la clé de signature reste la même.
