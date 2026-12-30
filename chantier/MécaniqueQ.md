# Mécanique quantique

## Introduction

La mécanique quantique est la théorie physique qui décrit la matière et le rayonnement à l'échelle microscopique. Elle permet de comprendre la structure des atomes, les propriétés des molécules, le comportement des électrons dans les solides et les interactions entre lumière et matière.

Elle est née au début du XXe siècle, lorsque plusieurs phénomènes expérimentaux ont mis en évidence les limites de la physique classique : rayonnement du corps noir, effet photoélectrique, spectres atomiques et stabilité des atomes.

La mécanique quantique ne consiste pas simplement à introduire des valeurs discrètes dans les équations classiques. Elle repose sur une structure mathématique différente, dans laquelle les états physiques sont représentés par des vecteurs ou des opérateurs, les grandeurs observables par des opérateurs et les résultats des mesures par des probabilités.

Cette théorie a profondément modifié notre conception de la réalité physique. Elle décrit des phénomènes sans équivalent classique direct, comme la superposition d'états, l'intrication et le caractère probabiliste des résultats de mesure.

---

## 1. Les fondements expérimentaux

Plusieurs expériences historiques ont conduit à la naissance de la théorie quantique.

### Le rayonnement du corps noir

La physique classique ne permettait pas de rendre compte correctement du spectre du rayonnement thermique. Planck introduisit en 1900 l'hypothèse selon laquelle les échanges d'énergie entre matière et rayonnement pouvaient se faire par quanta :

$$E=h\nu$$

où $h$ est la constante de Planck et $\nu$ la fréquence du rayonnement.

### L'effet photoélectrique

Einstein proposa en 1905 que la lumière puisse être considérée comme constituée de quanta d'énergie, les photons.

L'énergie d'un photon est :

$$E=h\nu$$

L'émission d'un électron par un matériau dépend ainsi de la fréquence de la lumière incidente et non simplement de son intensité.

### Les spectres atomiques

Les atomes absorbent et émettent de la lumière à des fréquences bien déterminées. Ces spectres discrets témoignent de l'existence de niveaux d'énergie quantifiés.

### La dualité onde-particule

Les expériences d'interférences montrent que la matière et la lumière peuvent manifester des propriétés ondulatoires, tandis que leur détection se fait sous forme d'événements localisés.

La dualité onde-particule ne signifie pas qu'une particule classique serait alternativement une petite bille et une onde matérielle. Elle révèle plutôt les limites de nos représentations classiques.

*Sous-page à développer :* [*Les expériences fondatrices de la physique quantique*](experiences-quantiques.html)*.*

---

## 2. L'état quantique et les probabilités

En mécanique classique, l'état d'un système de particules peut être décrit par les positions et les quantités de mouvement de ses constituants.

En mécanique quantique, l'état est représenté par un vecteur $|\psi\rangle$ appartenant à un espace de Hilbert.

Dans une représentation en position, cet état est décrit par une fonction d'onde :

$$\psi(\mathbf r,t)=\langle\mathbf r|\psi(t)\rangle$$

La fonction d'onde est généralement complexe. Son carré de module représente une densité de probabilité :

$$P(\mathbf r,t)=|\psi(\mathbf r,t)|^2$$

La probabilité de trouver une particule dans un volume $d^3r$ autour de la position $\mathbf r$ est :

$$dP=|\psi(\mathbf r,t)|^2d^3r$$

Pour une particule dont la position est définie dans tout l'espace :

$$\int_{\mathbb R^3}|\psi(\mathbf r,t)|^2d^3r=1$$

Cette condition exprime la normalisation de la fonction d'onde.

### La superposition des états

Un état quantique peut être une combinaison linéaire de plusieurs états possibles.

Si $|1\rangle$ et $|2\rangle$ sont deux états indépendants, un état général peut s'écrire :

$$|\psi\rangle=a|1\rangle+b|2\rangle$$

avec, pour deux états orthonormés :

$$|a|^2+|b|^2=1$$

Les coefficients complexes $a$ et $b$ sont des amplitudes de probabilité.

La superposition est l'une des propriétés fondamentales de la mécanique quantique. Elle est à l'origine des phénomènes d'interférences.

Il faut cependant souligner que la superposition dépend de la base choisie : un état qui est une superposition dans une représentation peut être un état propre dans une autre.

*Sous-page à développer :* [*États quantiques, espaces de Hilbert et probabilités*](formalisme-quantique.html)*.*

---

## 3. Les observables et la mesure

Les grandeurs physiques mesurables sont représentées par des opérateurs hermitiens (plus précisément auto-adjoints dans le cadre mathématique complet).

À chaque observable $A$ correspond un opérateur $\hat A$.

Les valeurs possibles d'une mesure sont les valeurs propres de cet opérateur :

$$\hat A|a_n\rangle=a_n|a_n\rangle$$

Si le système est dans un état $|\psi\rangle$, la probabilité d'obtenir la valeur $a_n$, dans le cas d'un spectre discret non dégénéré, est :

$$P(a_n)=|\langle a_n|\psi\rangle|^2$$

C'est la règle de Born.

La valeur moyenne d'une observable dans un état donné est :

$$\langle A\rangle=\langle\psi|\hat A|\psi\rangle$$

Cette expression permet de calculer la moyenne des résultats obtenus lors d'une série de mesures réalisées sur des systèmes préparés dans le même état.

### Grandeurs compatibles et incompatibles

Deux observables sont représentées par des opérateurs qui ne commutent pas nécessairement.

Leur commutateur est défini par :

$$[\hat A,\hat B]=\hat A\hat B-\hat B\hat A$$

Si :

$$[\hat A,\hat B]=0$$

les deux observables possèdent des états propres communs dans les conditions usuelles, et peuvent être simultanément déterminées.

Dans le cas contraire, elles sont incompatibles au sens de la mesure quantique.

Pour la position et la quantité de mouvement :

$$[\hat x,\hat p_x]=i\hbar$$

Cette relation conduit à l'inégalité d'Heisenberg :

$$\Delta x\,\Delta p_x\geq\frac{\hbar}{2}$$

L'incertitude quantique ne traduit pas simplement l'imprécision des instruments de mesure. Elle est une propriété intrinsèque de la structure mathématique des états quantiques.

*Sous-page à développer :* [*Opérateurs, observables et mesure quantique*](observables-mesure.html)*.*

---

## 4. La dynamique quantique

L'évolution temporelle d'un système quantique isolé est décrite par l'équation de Schrödinger :

$$i\hbar\frac{\partial}{\partial t}|\psi(t)\rangle
=\hat H|\psi(t)\rangle$$

où $\hat H$ est l'opérateur Hamiltonien du système.

Dans la représentation en position :

$$\left[-\frac{\hbar^2}{2m}\nabla^2+V(\mathbf r,t)\right]\psi
=i\hbar\frac{\partial}{\partial t}\psi(\mathbf r,t)$$

pour une particule non relativiste de masse $m$ soumise à un potentiel $V$.

Lorsque le potentiel ne dépend pas du temps, on peut rechercher des états stationnaires de la forme :

$$|\psi(t)\rangle=e^{-iEt/\hbar}|\phi\rangle$$

L'équation de Schrödinger devient alors une équation aux valeurs propres :

$$\hat H|\phi\rangle=E|\phi\rangle$$

Les énergies accessibles sont déterminées par les valeurs propres de l'Hamiltonien.

Dans les systèmes liés, les conditions physiques imposées aux fonctions d'onde conduisent souvent à un spectre discret d'énergie.

Cette quantification explique notamment les spectres d'absorption et d'émission des atomes.

*Sous-page à développer :* [*L'équation de Schrödinger et l'évolution temporelle*](equation-schrodinger.html)*.*

---

## 5. Quelques systèmes quantiques fondamentaux

La mécanique quantique prend tout son sens lorsqu'on applique son formalisme à des systèmes physiques concrets.

### Le puits de potentiel

Une particule confinée dans une région de l'espace ne peut généralement pas posséder une énergie quelconque.

Le puits de potentiel permet d'introduire simplement la quantification des niveaux d'énergie.

### L'oscillateur harmonique

L'oscillateur harmonique quantique constitue l'un des systèmes les plus importants de la théorie.

Son Hamiltonien est :

$$\hat H=\frac{\hat p^2}{2m}
+\frac12m\omega^2\hat x^2$$

Ses niveaux d'énergie sont :

$$E_n=\hbar\omega\left(n+\frac12\right)$$

avec $n=0,1,2,\ldots$.

L'énergie fondamentale n'est donc pas nulle. C'est l'énergie de point zéro.

L'oscillateur harmonique intervient dans de nombreux domaines : vibrations moléculaires, phonons dans les solides, modes du champ électromagnétique et théorie quantique des champs.

### L'atome d'hydrogène

L'étude quantique de l'atome d'hydrogène permet de comprendre l'organisation des orbitales électroniques et les niveaux d'énergie atomiques.

Elle conduit naturellement aux nombres quantiques, au moment cinétique orbital et au spin.

*Sous-page à développer :* [*Applications de l'équation de Schrödinger*]

---

## 6. Moment cinétique et spin

Le moment cinétique joue un rôle central en mécanique quantique.

Le moment cinétique orbital est associé au mouvement spatial d'une particule :

$$\hat{\mathbf L}=\hat{\mathbf r}\times\hat{\mathbf p}$$

Ses composantes ne commutent pas entre elles :

$$[\hat L_x,\hat L_y]=i\hbar\hat L_z$$

avec les relations cycliques correspondantes.

Le spin est un moment cinétique intrinsèque, sans équivalent direct en mécanique classique.

Il ne correspond pas à la rotation d'une petite sphère matérielle sur elle-même.

Pour un spin $1/2$, les composantes de l'opérateur de spin sont représentées par les matrices de Pauli :

$$\hat S_i=\frac{\hbar}{2}\sigma_i$$

Ces matrices constituent un outil particulièrement simple pour étudier les systèmes quantiques à deux états.

L'expérience de Stern et Gerlach met en évidence la quantification de la projection du moment cinétique et fournit une illustration expérimentale essentielle de la structure quantique.

*Sous-page à développer :* [*Moment cinétique et spin*]

---

## 7. Les particules identiques : bosons et fermions

En mécanique classique, deux particules identiques peuvent être considérées comme deux objets distincts dont on suit individuellement les trajectoires.

En mécanique quantique, les particules identiques sont indiscernables. L'échange de deux particules ne doit pas conduire à un état physiquement différent.

Pour deux particules, la fonction d'onde doit donc être symétrique ou antisymétrique lors de leur permutation :

$$\psi(1,2)=+\psi(2,1)$$

pour les bosons, et :

$$\psi(1,2)=-\psi(2,1)$$

pour les fermions.

Les bosons possèdent un spin entier, tandis que les fermions possèdent un spin demi-entier.

Cette distinction est à l'origine de propriétés fondamentales de la matière :

- Le principe d'exclusion de Pauli interdit à deux fermions identiques d'occuper simultanément le même état quantique complet.

- Les bosons peuvent au contraire occuper un même état, ce qui permet notamment les phénomènes de condensation de Bose-Einstein.

Cette distinction permet de comprendre une grande partie de la structure électronique des atomes et des propriétés des solides.

*Sous-page à développer :* [*Bosons, fermions et particules identiques*]

---

## 8. Intrication et non-localité quantique

Deux systèmes quantiques peuvent former un état commun qui ne peut pas être décomposé en deux états indépendants.

On parle alors d'intrication quantique.

Un exemple célèbre est l'état singulet de deux spins $1/2$ :

$$|\psi^-\rangle
=\frac{1}{\sqrt2}\left(
|\uparrow\rangle_A|\downarrow\rangle_B
-|\downarrow\rangle_A|\uparrow\rangle_B
\right)$$

La mesure du spin de la première particule permet de prédire parfaitement le résultat d'une mesure correspondante sur la seconde, même lorsque les deux systèmes sont très éloignés.

Les expériences inspirées du paradoxe EPR et les tests des inégalités de Bell ont montré que les corrélations quantiques ne peuvent pas être reproduites par une théorie satisfaisant simultanément les hypothèses de localité et de réalisme utilisées dans les théorèmes de Bell.

Cela ne signifie pas que l'on puisse transmettre une information plus vite que la lumière.

L'intrication révèle néanmoins une caractéristique profonde de la mécanique quantique : l'état global d'un système composé contient des informations qui ne sont pas réductibles aux états individuels de ses constituants.

*Sous-page à développer :* [*Intrication, paradoxe EPR et inégalités de Bell*]

---

## 9. Mesure, décohérence et interprétations

La mécanique quantique distingue l'évolution d'un système isolé, décrite par l'équation de Schrödinger, et les résultats obtenus lors d'une mesure.

Cette distinction soulève une question fondamentale : comment comprendre le passage d'un état quantique en superposition à un résultat expérimental déterminé ?

Le problème de la mesure est l'une des grandes questions conceptuelles de la physique quantique.

La décohérence apporte un élément essentiel de compréhension. Lorsqu'un système interagit avec son environnement, les corrélations entre le système et les nombreux degrés de liberté environnants peuvent rendre les interférences entre certaines composantes de l'état pratiquement inobservables.

La décohérence explique ainsi pourquoi les comportements classiques émergent dans de nombreuses situations macroscopiques.

Elle ne constitue cependant pas, à elle seule, une solution unanimement acceptée au problème de la sélection d'un résultat unique lors d'une mesure.

Plusieurs interprétations de la mécanique quantique coexistent : interprétation de Copenhague, mondes multiples, approches à variables cachées, interprétations relationnelles ou informationnelles.

Elles ne modifient pas nécessairement les prédictions expérimentales de la théorie, mais proposent des conceptions différentes de ce que représente l'état quantique.

*Sous-page à développer :* [*Mesure quantique et décohérence*](mesure-decoherence.html)*.*

---

## 10. Mécanique quantique et physique classique

La mécanique quantique n'invalide pas la mécanique classique. Elle en précise le domaine de validité.

À l'échelle macroscopique, les effets quantiques deviennent souvent difficiles à observer, et les prédictions classiques constituent d'excellentes approximations.

Le passage d'une description quantique à une description classique fait intervenir plusieurs mécanismes :

- La petitesse de l'action quantique devant les échelles d'action caractéristiques du système.

- La décohérence due aux interactions avec l'environnement.

- Le comportement des valeurs moyennes et des distributions de probabilité dans les régimes appropriés.

Le principe de correspondance impose que les prédictions quantiques retrouvent les résultats classiques dans les limites où ces derniers ont été expérimentalement validés.

Il ne s'agit toutefois pas d'une simple substitution de $h$ par zéro. La transition dépend du système, des observables étudiées et de la manière dont on passe d'une description à l'autre.

---

## 11. De la mécanique quantique à la théorie quantique des champs

La mécanique quantique non relativiste décrit avec succès les systèmes atomiques et moléculaires dans de nombreuses situations.

Mais elle devient insuffisante lorsque les effets relativistes sont importants ou lorsque les processus impliquent la création et l'annihilation de particules.

L'équation de Dirac constitue une première étape importante dans l'unification de la mécanique quantique et de la relativité restreinte.

Elle décrit notamment les fermions relativistes de spin $1/2$ et conduit naturellement à l'existence de l'antimatière.

La théorie quantique des champs généralise ensuite la description quantique en attribuant un statut fondamental aux champs, dont les excitations sont interprétées comme des particules.

Elle constitue le cadre théorique du modèle standard des particules et de la description quantique des interactions fondamentales, à l'exception de la gravitation quantique, qui reste un problème ouvert.

*Développements ultérieurs :* [*Équation de Dirac*] *et* [*Introduction à la théorie quantique des champs*]

---

## Conclusion

La mécanique quantique est aujourd'hui l'une des théories les mieux vérifiées expérimentalement.

Elle permet de comprendre la stabilité de la matière, les propriétés des atomes, la structure des molécules et une grande partie des phénomènes électroniques et optiques.

Elle est également à l'origine de nombreuses technologies modernes : lasers, semi-conducteurs, imagerie par résonance magnétique, horloges atomiques et dispositifs quantiques.

Mais au-delà de ses applications, elle pose une question fondamentale : quelle représentation de la réalité physique peut-on construire à partir d'une théorie dont les prédictions sont probabilistes et dont les états peuvent présenter des corrélations impossibles à reproduire classiquement ?

La mécanique quantique fournit un cadre mathématique extrêmement puissant pour répondre aux questions expérimentales. L'interprétation de ce cadre reste, elle, un sujet de recherche et de débat.

---

## Pour approfondir

Quelques références classiques :

- Richard Feynman, Robert Leighton et Matthew Sands, *The Feynman Lectures on Physics*, volume III.

- Claude Cohen-Tannoudji, Bernard Diu et Franck Laloë, *Mécanique quantique*.

- Lev Landau et Evgueni Lifchitz, *Mécanique quantique*.

- David J. Griffiths et Darrell F. Schroeter, *Introduction to Quantum Mechanics*.

Les sous-pages proposées dans ce chapitre seront progressivement développées à partir de ces fondements, en privilégiant les démonstrations, les exemples physiques et les liens avec les autres domaines de la physique.
