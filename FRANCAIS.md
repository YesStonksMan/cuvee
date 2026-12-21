<p align="center">
  <img src="branding/cuvee-icon-1024.png" width="88" alt="">
</p>
<h1 align="center">Cuvee — Jouer aux jeux Windows sur Mac</h1>
<p align="center">
  Installe Steam, connecte-toi et lance tes jeux Windows compatibles depuis ton Mac.<br>
Cuvee est gratuit et open source. Les jeux tournent sur ton Mac grâce à Wine et Metal.
</p>
<p align="center"><strong>Apple Silicon (M1 ou plus récent) · macOS 15 ou ultérieur · Rosetta 2</strong></p>
<p align="center">
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg"><img src="branding/download-fr.svg" alt="Télécharger Cuvee pour Mac (PKG, 589 Mo)" width="254"></a>
</p>
<p align="center">
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg">PKG&nbsp;·&nbsp;589&nbsp;Mo</a> &nbsp;·&nbsp;
  <a href="https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.dmg">DMG&nbsp;·&nbsp;654&nbsp;Mo</a> &nbsp;·&nbsp;
  <a href="https://github.com/YesStonksMan/cuvee/releases/tag/v1.1.1">Préversion&nbsp;1.1.1</a> &nbsp;·&nbsp;
  <a href="README.md">Read in English</a>
</p>

![Cuvee 1.1.1 sur macOS avec le lanceur Steam et cinq jaquettes de jeux en exemple](branding/steam-library-fr.png)

*Bibliothèque Steam d’exemple dans Cuvee 1.1.1. Les jeux ne sont pas inclus. La compatibilité varie selon le titre.*

## Mon jeu peut-il tourner sur Mac ?

Si ton jeu propose DirectX 11 et 12, **choisis DirectX 11**. La version téléchargeable inclut Metal via DXMT pour DirectX 10 et 11, ainsi qu’OpenGL. Elle ne prend pas en charge les Mac Intel ni les jeux qui exigent DirectX 12, Vulkan ou un anti-triche qui fonctionne au niveau du noyau.

**Problème connu de la version 1.1.1** — Quand Cuvee crée un environnement Windows (une *bouteille*), le fichier `winemetal.dll` peut manquer. Les jeux DirectX 10 et 11 peuvent alors refuser de démarrer. [Voir le correctif proposé et les tests](https://github.com/YesStonksMan/cuvee/pull/10).

## Lancer ton premier jeu Steam

1. **Installe Cuvee.** Ouvre le [fichier PKG](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/Cuvee-1.1.1-macOS-AppleSilicon.pkg) ou glisse Cuvee depuis le DMG dans Applications. Tu n’as besoin ni du Terminal, ni de Homebrew, ni de Xcode.
2. **Installe Steam.** Ouvre Cuvee, puis clique sur **Installer** à côté de Steam dans la barre latérale. Connecte-toi avec ton compte. macOS peut te proposer d’installer Rosetta 2.
3. **Choisis un jeu.** Installe un jeu Windows compatible depuis Steam. Dans Cuvee, ouvre **Tous les jeux**, cherche son nom et clique sur sa jaquette pour le lancer.

> **Avant la première ouverture** — Cette préversion utilise une signature ad hoc et Apple ne l’a pas notariée. macOS peut donc la bloquer. Vérifie les [fichiers de la version](https://github.com/YesStonksMan/cuvee/releases/tag/v1.1.1) et les [empreintes SHA-256](https://github.com/YesStonksMan/cuvee/releases/download/v1.1.1/SHA256SUMS.txt). Garde Gatekeeper activé. [Consulter le guide d’installation](packaging/INSTALL.txt).

## Bibliothèque et réglages

- **Lanceurs.** Installe Steam ou Epic Games depuis la barre latérale. La bibliothèque affiche les jeux Steam installés. Pour les autres jeux, passe par leur lanceur.
- **Graphismes.** Choisis Metal ou OpenGL pour chaque bouteille. Avec Metal, tu peux essayer la mise à l’échelle MetalFX. Les réglages s’appliquent au lancement suivant.
- **Mises à jour.** Cuvee te signale les nouvelles versions. Tu choisis quand les installer. Tes jeux et tes réglages restent dans ton dossier utilisateur. Pour vérifier manuellement, choisis **Cuvee → Rechercher les mises à jour…**.

Ton jeu fonctionne ou bloque au lancement ? [Partage ton essai](https://github.com/YesStonksMan/cuvee/issues/new) en précisant le jeu, la puce de ton Mac, les versions de macOS et de Cuvee, le moteur graphique et si tu as pu jouer au-delà du menu.

## Compteur FPS de Steam

Steam affiche environ deux fois trop d’images par seconde ? La [compilation optionnelle avec DXMT 0.81](BUILD.md#steam-fps-counter) a corrigé cet écart pendant un test local sur *theHunter: Call of the Wild*. L’installateur 1.1.1 utilise encore DXMT 0.80.

## Code source et licence

[Compilation](BUILD.md#build) · [Essais de jeux et limites](BUILD.md#developer-build-test-results) · [Commandes](BUILD.md#use) · [Historique](CHANGELOG.md)

Cuvee utilise Wine 11.0 compilé à partir des sources publiques de CrossOver 26.3 de CodeWeavers. Le projet est indépendant de CodeWeavers, Valve et Epic Games. L’application, les scripts, l’icône et les correctifs de Cuvee sont sous [licence LGPL-2.1 ou ultérieure](LICENSE). Les [composants tiers](packaging/THIRD-PARTY-NOTICES.txt), marques et illustrations restent la propriété de leurs auteurs.
