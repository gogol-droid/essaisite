# Toute la Physique

Les pages HTML publiées sont générées depuis les fichiers Markdown de `textes` et la configuration de `build-pages.ps1`. Pour modifier un texte, éditez son fichier Markdown. Pour changer la légende de l'illustration principale, modifiez la propriété `Caption` de la page correspondante dans la liste `$pages` de `build-pages.ps1` ; cette valeur est conservée à chaque génération.

Pour construire le site complet dans le répertoire `dist`, utilisez :

```powershell
.\build-site.ps1
```

Le répertoire `dist` contient uniquement les fichiers destinés aux visiteurs : `index.html`, `styles.css`, `pages`, `photos` et `progjava`. Il peut être supprimé puis reconstruire sans risque ; GitHub Actions publie exclusivement `dist/`. Le générateur récupère le titre de chaque page dans son premier élément `<h1>` et trie les pages par nom de fichier.

## Ajouter une page

Les fichiers HTML de `dist/pages` sont générés : ne les modifiez pas à la main. Pour ajouter un chapitre, créez son Markdown, ajoutez si besoin son illustration, puis déclarez la page dans `$pages` de `build-pages.ps1`.

Exemple pour une page **Statodynamique** avec `textes/stato.md` et `photos/stato.png` :

1. Créez `textes/stato.md`.
2. Copiez l'illustration dans `photos/stato.png`.
3. Ajoutez cette entrée à `$pages` dans `build-pages.ps1` :

   ```powershell
   @{ Page = "statodynamique.html"; Title = "Statodynamique"; Text = "stato.md"; Photo = "stato.png" }
   ```

4. Générez le site complet :

   ```powershell
   .\build-site.ps1
   ```

Pour une sous-page, ajoutez `Parent`, `ParentTitle` et `Index = $false`. Exemple :

```powershell
@{ Page = "statodynamique-exemple.html"; Title = "Un exemple de statodynamique"; Text = "stato-exemple.md"; Parent = "statodynamique.html"; ParentTitle = "Statodynamique"; Index = $false; Eyebrow = "Approfondissement" }
```

## Retirer une page

1. Supprimez l'association correspondante dans la liste `$pages` de `build-pages.ps1`.
2. La page générée disparaîtra du prochain build `dist/pages`.
3. Supprimez éventuellement les fichiers devenus inutiles dans `textes` et `photos`.
4. Régénérez l'index :

   ```powershell
   .\build-site.ps1
   ```

L'ancien lien disparaîtra alors de la page d'accueil. Les fichiers Markdown, images et programmes ne sont pas supprimés automatiquement.

Les textes peuvent être écrits dans les fichiers Markdown du dossier `textes`. Après une modification, générez les pages avec :

```powershell
.\build-site.ps1
```

Ce script ne surveille pas les fichiers et ne lance aucune mise à jour automatique. Il transforme les titres Markdown (de `#` à `#####`), les paragraphes, le gras, les listes non ordonnées introduites par `-` et les tableaux Markdown en HTML. Les titres sont décalés d'un niveau dans les pages pour réserver le `<h1>` au titre de la page : `#` devient `<h2>` et `####` devient `<h5>`.

### Formules LaTeX

Les formules doivent être écrites entre `$...$` pour une formule en ligne, ou entre `$$...$$` pour une formule centrée. Pour assurer le rendu dans MarkText comme dans le site, écrivez chaque formule centrée sur une seule ligne et utilisez un seul antislash dans le fichier Markdown :

```text
$$\vec{F} = m \vec{a}$$
```

Le générateur accepte aussi les fichiers exportés par certains éditeurs qui contiennent `\\vec` et des caractères Markdown échappés comme `\#` ou `\*`. MarkText sert à rédiger les fichiers ; il ne suffit pas à lui seul pour afficher les formules dans le navigateur. Les pages chargent MathJax pour effectuer ce rendu.

Une mention explicite comme `progjava\random_walk.html` dans un fichier Markdown devient automatiquement un lien vers le fichier local correspondant. Le programme doit exister dans le dossier `progjava`.

Ressources locales : `schema-maxwell.html` et `schema-mecanique-fluides.html` sont des schémas, `gif-marche-aleatoire.html` est un GIF pédagogique, et `Pendule.html` ainsi que `random_walk.html` sont des simulations.

La simulation de marche aléatoire utilise une copie locale et versionnée de Chart.js dans `progjava/js/chart.umd.min.js`. Elle ne dépend donc plus d'un CDN externe. Cette copie correspond à Chart.js 4.4.4 ; son empreinte SHA-256 est `B38076762F7363BC9E912B68B8E034826798DB5DF26BB61F000EC2E7A3137BC7`.

Associations actuelles :

- `dist/pages/mecanique-classique.html` : `photos/illustMecaClass.png` et `textes/MecaniqueClassique.md`
- `dist/pages/mecanique-classique-exemples-calculs.html` : `textes/MecaniqueClassique_Gravitation.md` (sous-page liée depuis la page de mécanique classique et exclue de la liste des domaines)
- `dist/pages/mecanique-classique-exemples-oscillateur.html` : `textes/MecaniqueClassique_Oscillateur.md` (sous-page liée depuis la page de mécanique classique et exclue de la liste des domaines)
- `dist/pages/thermodynamique-classique.html` : `photos/illustThermoClass.png` et `textes/Thermodynamique.md`
- `dist/pages/thermodynamique-classique-exemples-equilibre.html` : `textes/souspage1Thermo.md` (sous-page liée, exclue de la liste des domaines)
- `dist/pages/thermodynamique-classique-exemples-pression.html` : `textes/souspage2Thermo.md` (sous-page liée, exclue de la liste des domaines)
- `dist/pages/thermodynamique-statistique.html` : `photos/illustThermoStat.png` et `textes/ThermodynamiqueStatistique.md`
- `dist/pages/ThermoStatGazParfait.html` : `textes/ThermoStatGazParfait.md` (sous-page liée depuis la thermodynamique statistique)
- `dist/pages/ThermoStatCorpsNoir.html` : `textes/ThermoStatCorpsNoir.md` (sous-page liée depuis la thermodynamique statistique)
- `dist/pages/ThermoStatFermi.html` : `textes/ThermoStatFermi.md` (sous-page liée depuis la thermodynamique statistique)
- `dist/pages/mecanique-quantique.html` : `photos/illustMecaQ.png` et `textes/MecaniqueQuantique.md`
- `dist/pages/mecanique-quantique-formalisme.html` : `textes/MecaQ_Formalisme.md` (sous-page liée depuis la mécanique quantique)
- `dist/pages/electromagnetisme.html` : `photos/illustElectromag.png` et `textes/Electromag.md`
- `dist/pages/electromagnetisme-sources.html`, `dist/pages/electromagnetisme-matiere.html` et `dist/pages/electromagnetisme-circuits-electriques.html` : sous-pages liées depuis l'électromagnétisme, exclues de la liste des domaines
- `dist/pages/relativite-restreinte.html` : `photos/illustRelatRest.png` et `textes/Relativite.md`
- `dist/pages/relativite-generale.html` : `photos/IllustRelatGen.png` et `textes/RelativiteGen.md`
- `dist/pages/optique.html` : `photos/illustOptic.png` et `textes/Optique.md`
- `dist/pages/physique-des-particules.html` : `photos/illustPhysParticule.png` et `textes/PhysParticule.md`
- `dist/pages/mecanique-des-fluides.html` : `photos/Mecafluide.png` et `textes/Mecafluide.md`
