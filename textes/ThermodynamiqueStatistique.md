# Thermodynamique statistique

## Introduction — Du microscopique au macroscopique

Un gaz enfermé dans un récipient contient typiquement de l'ordre de $10^{23}$ particules.

Chacune possède une position, une vitesse et une énergie. En principe, si nous connaissions les conditions initiales et les lois de leurs interactions, la mécanique classique permettrait de calculer leur évolution.

Mais comment passer de cette multitude de mouvements individuels à quelques grandeurs macroscopiques comme la pression, la température ou l'énergie interne ?

C'est précisément le problème auquel répond la **thermodynamique statistique**.

Elle établit un lien entre les propriétés microscopiques de la matière et les grandeurs thermodynamiques mesurables. Elle permet notamment de comprendre pourquoi des systèmes constitués d'un nombre immense de particules présentent des comportements macroscopiques remarquablement réguliers, alors que leur évolution microscopique peut être extrêmement complexe.

La démarche repose sur une idée fondamentale : nous ne cherchons généralement pas à connaître l'état exact de chaque particule, mais à déterminer les propriétés statistiques de l'ensemble.

## 1. Micro-états et macro-états

Imaginons un gaz parfait constitué de $N$ particules.

Pour décrire complètement son état microscopique classique, il faudrait connaître les positions et les quantités de mouvement de toutes les particules.

Un micro-état est donc représenté par un point dans un espace à $6N$ dimensions, appelé **espace des phases** :

$$
\Gamma=(\vec r_1,\ldots,\vec r_N,\vec p_1,\ldots,\vec p_N)
$$

Chaque point de cet espace correspond à une configuration microscopique possible.

À notre échelle, nous ne mesurons pourtant que quelques grandeurs globales :

- La pression $P$.
- Le volume $V$.
- La température $T$.
- L'énergie interne $U$.
- Le nombre de particules $N$.

Ces grandeurs définissent un état macroscopique.

Un même macro-état peut correspondre à un très grand nombre de micro-états différents.

C'est cette multiplicité des configurations microscopiques qui constitue le point de départ de la physique statistique.

### Une première expérience de pensée

Supposons que nous disposions d'un récipient divisé en deux compartiments de même volume.

Nous plaçons un gaz dans le compartiment gauche et laissons le compartiment droit vide.

Lorsque nous supprimons la séparation, le gaz se répartit spontanément dans tout le récipient.

Pourquoi ?

Il existe beaucoup plus de configurations microscopiques correspondant à une répartition homogène qu'à une situation où toutes les particules occupent la moitié du récipient.

Le retour spontané vers la configuration initiale n'est pas interdit par les lois microscopiques, mais il devient extraordinairement improbable lorsque le nombre de particules est immense.

C'est une première interprétation statistique de l'irréversibilité.

## 2. Entropie et multiplicité des configurations

### D'où vient la notion d'entropie ?

L'entropie n'a pas d'abord été définie à partir des atomes. En 1865, Rudolf Clausius l'introduit en thermodynamique macroscopique. Pour une transformation réversible, sa variation est :

$$ dS = \frac{\delta Q_{\mathrm{rev}}}{T} $$

Cette définition est très efficace, mais elle laisse une question sans réponse : pourquoi l'entropie augmente-t-elle dans les processus irréversibles, alors que les lois microscopiques de la mécanique sont réversibles ? Si l'on renversait instantanément les vitesses de toutes les molécules d'un gaz qui vient de se détendre, la mécanique classique prévoit qu'il referait son histoire en sens inverse.

La réponse de Ludwig Boltzmann consiste à changer le statut du second principe. Le retour en arrière n'est pas interdit, il est seulement extraordinairement improbable. Si les micro-états accessibles sont équiprobables, la probabilité d'un macro-état est proportionnelle au nombre $\Omega$ de micro-états qui le réalisent. L'équilibre correspond donc au macro-état qui possède, de très loin, le plus grand nombre de réalisations microscopiques.

#### Pourquoi un logarithme ?

Considérons un système isolé dont l'énergie est fixée. On peut associer à chaque macro-état un nombre $\Omega$ de micro-états compatibles avec les contraintes imposées.

Nous cherchons une fonction $S(\Omega)$ croissante, et telle que l'entropie de deux systèmes indépendants soit la somme de leurs entropies. Or les nombres de configurations se multiplient, alors que les entropies s'additionnent :

$$ \Omega_{AB}=\Omega_A\Omega_B \qquad S_{AB}=S_A+S_B $$

Il faut donc une fonction qui transforme une multiplication en addition. À une constante multiplicative près, c'est le logarithme :

$$ \boxed{S=k_B\ln\Omega} $$

où $k_B$ est la constante de Boltzmann. Boltzmann avait établi que $S$ est proportionnelle à $\ln\Omega$ ; l'écriture avec la constante $k_B$ est due à Max Planck. Cette constante relie le comptage microscopique, sans dimension, aux unités de l'entropie thermodynamique, et elle fixe l'échelle de température.
![Pour deux systèmes indépendants, les configurations se multiplient et les entropies s’additionnent.](../photos/Fig1ThermostatEntropie.png)

Un contrôle simple permet de vérifier la cohérence des deux descriptions. Lorsqu'un gaz se détend en doublant son volume, le nombre de configurations de positions est multiplié par $2^N$, donc :

$$ \Delta S=Nk_B\ln 2 $$

![Doubler le volume double le nombre de positions accessibles à chaque particule ; pour (N) particules, le nombre de configurations est multiplié par (2^N).](../photos/Fig2ThermostatEntropie.png)
Le calcul thermodynamique, en suivant un chemin isotherme réversible entre les mêmes états, donne pour un gaz parfait $\Delta S=\int P\,dV/T=Nk_B\ln 2$. Les deux descriptions coïncident.

L'entropie mesure ainsi, à une constante fondamentale près, le logarithme du nombre de configurations microscopiques compatibles avec la description macroscopique retenue. Pour un système classique, l'espace des phases est continu : $\Omega$ doit alors être défini à partir d'une mesure convenablement normalisée de la région accessible, et ne désigne pas le dénombrement littéral de points.

### Le deuxième principe retrouve une interprétation microscopique

Lorsqu'un système isolé évolue spontanément vers l'équilibre, il tend vers les macro-états qui correspondent au plus grand nombre de micro-états. On retrouve ainsi le deuxième principe de la thermodynamique :

$$
\boxed{\Delta S_{\mathrm{total}}\geq 0}
$$

L'entropie d'équilibre correspond au maximum compatible avec les contraintes imposées.

Il ne s'agit pas d'une interdiction absolue des fluctuations vers des états moins probables. C'est une propriété statistique : pour un système macroscopique, les écarts importants à l'équilibre sont extraordinairement improbables.

**À retenir :** l'entropie n'est pas simplement une mesure du désordre. Elle caractérise la multiplicité des configurations microscopiques compatibles avec la description macroscopique retenue.

## 3. Température et équilibre statistique

La température possède une interprétation particulièrement intéressante en physique statistique.

Imaginons deux systèmes A et B, isolés de l'extérieur, mais pouvant échanger de l'énergie. Leurs volumes et leurs nombres de particules sont maintenus fixes.

Leur énergie totale est conservée :

$$
U_A+U_B=U_{\mathrm{total}}
$$

L'entropie totale s'écrit :

$$
S_{\mathrm{total}}=S_A(U_A)+S_B(U_B)
$$

À l'équilibre, l'entropie totale est maximale par rapport aux échanges d'énergie. Comme $dU_B=-dU_A$, la condition de stationnarité donne :

$$
dS_{\mathrm{total}}
=\left[
\left(\frac{\partial S_A}{\partial U_A}\right)_{V_A,N_A}
-\left(\frac{\partial S_B}{\partial U_B}\right)_{V_B,N_B}
\right]dU_A=0
$$

pour toute variation admissible $dU_A$. Par conséquent :

$$
\left(\frac{\partial S_A}{\partial U_A}\right)_{V_A,N_A}
=\left(\frac{\partial S_B}{\partial U_B}\right)_{V_B,N_B}
$$

Avec la définition thermodynamique

$$
\frac{1}{T}=\left(\frac{\partial S}{\partial U}\right)_{V,N}
$$

on retrouve bien :

$$
\boxed{T_A=T_B}
$$

Cette démonstration montre que la température n'est pas une grandeur arbitrairement introduite pour décrire l'agitation thermique. Elle apparaît naturellement lorsqu'on recherche l'équilibre statistique de deux systèmes capables d'échanger de l'énergie.

Elle permet également de comprendre pourquoi la température caractérise une propriété collective d'un très grand nombre de particules.

## 4. Les ensembles statistiques

Pour décrire un système, nous devons préciser les conditions expérimentales auxquelles il est soumis.

Selon les échanges possibles avec l'environnement, on utilise différents ensembles statistiques.

### L'ensemble microcanonique

Le système est isolé :

- Énergie constante.
- Volume constant.
- Nombre de particules constant.

Dans le postulat microcanonique, les micro-états accessibles à énergie fixée sont considérés équiprobables à l'équilibre. En mécanique classique, cela correspond à une densité de probabilité uniforme dans l'espace des phases accessible.

C’est le cadre dans lequel l’entropie de Boltzmann a été introduite à la section 2.

### L'ensemble canonique

Le système est en contact avec un thermostat. Son énergie peut fluctuer, mais sa température est imposée.

Pourquoi la probabilité d'un micro-état dépend-elle exponentiellement de son énergie ? Pour le comprendre, considérons ensemble le système et le thermostat. Supposons le couplage faible, de sorte que leurs énergies s'additionnent, et l'ensemble isolé, d'énergie totale $E_{\mathrm{tot}}$. Le thermostat joue le rôle d'un réservoir immense.

Si le système est dans un micro-état $i$ d'énergie $E_i$, il reste $E_{\mathrm{tot}}-E_i$ pour le réservoir. Le nombre de configurations du réservoir compatibles avec cet état est proportionnel à $\Omega_R(E_{\mathrm{tot}}-E_i)$, donc :

$$ p_i \propto \Omega_R(E_{\mathrm{tot}}-E_i)=\exp\left(\frac{S_R(E_{\mathrm{tot}}-E_i)}{k_B}\right) $$

Le réservoir étant immense, prélever l'énergie $E_i$ modifie très peu sa température. On peut donc développer son entropie au premier ordre :

$$ S_R(E_{\mathrm{tot}}-E_i)\simeq S_R(E_{\mathrm{tot}})-\frac{E_i}{T} $$

car $\left(\frac{\partial S_R}{\partial E_R}\right)_{V_R,N_R}=\frac{1}{T}$. Le premier terme est le même pour tous les états $i$ : le facteur correspondant se simplifie lorsqu'on normalise les probabilités. Il reste le poids de Boltzmann :

$$ p_i \propto e^{-\beta E_i} \qquad \beta=\frac{1}{k_BT} $$

Il ne reste qu'à imposer $\sum_i p_i=1$. On définit donc la fonction de partition :

$$ Z=\sum_i e^{-\beta E_i} $$

et la probabilité du micro-état $i$ s'écrit :

$$ \boxed{p_i=\frac{1}{Z}e^{-\beta E_i}} $$

$Z$ n'est donc pas introduite arbitrairement : c'est le dénominateur imposé par la normalisation des probabilités. Son nom allemand, *Zustandssumme*, signifie « somme sur les états ».

Les états de faible énergie sont statistiquement favorisés, mais les états de plus haute énergie restent accessibles avec une probabilité qui dépend de la température.

### L'ensemble grand canonique

Le système peut échanger à la fois de l'énergie et des particules avec son environnement. La température et le potentiel chimique sont imposés.

Reprenons le raisonnement du réservoir. Si le système est dans un micro-état $i$ d'énergie $E_i$ et contenant $N_i$ particules, il reste $E_{\mathrm{tot}}-E_i$ et $N_{\mathrm{tot}}-N_i$ pour le réservoir. Donc :

$$ p_i \propto \exp\left(\frac{S_R(E_{\mathrm{tot}}-E_i,N_{\mathrm{tot}}-N_i)}{k_B}\right) $$

Le réservoir étant immense, on développe son entropie au premier ordre. Comme $dS=\frac{1}{T}dU+\frac{P}{T}dV-\frac{\mu}{T}dN$, on a $\left(\frac{\partial S_R}{\partial E_R}\right)=\frac{1}{T}$ et $\left(\frac{\partial S_R}{\partial N_R}\right)=-\frac{\mu}{T}$, d'où :

$$ S_R(E_{\mathrm{tot}}-E_i,N_{\mathrm{tot}}-N_i)\simeq S_R(E_{\mathrm{tot}},N_{\mathrm{tot}})-\frac{E_i}{T}+\frac{\mu N_i}{T} $$

Le premier terme se simplifie dans la normalisation. Il reste le poids grand canonique :

$$ p_i \propto e^{-\beta(E_i-\mu N_i)} $$

On définit donc la fonction de partition grand canonique, où la somme porte sur les micro-états de tous les nombres de particules possibles :

$$ \mathcal Z=\sum_i e^{-\beta(E_i-\mu N_i)} $$

et la probabilité s'écrit :

$$ \boxed{ p_i=\frac{1}{\mathcal Z} e^{-\beta(E_i-\mu N_i)} } $$

Le potentiel chimique $\mu$ est celui du réservoir : à énergie $E_i$ fixée, plus $\mu$ est élevé, plus les états contenant davantage de particules sont favorisés.

De même que $F=-k_BT\ln Z$ dans l'ensemble canonique, on a ici $-k_BT\ln\mathcal Z=F-\mu\langle N\rangle$, où F est l'energie libre introduite à la section suivante.

Cet ensemble est particulièrement utile pour étudier les échanges de matière, les mélanges et les systèmes dont le nombre de particules n'est pas fixé.

## 5. La fonction de partition : un outil central

La fonction de partition n'est pas seulement un facteur de normalisation des probabilités. Elle contient une grande partie de l'information thermodynamique du système.

### Une transformée de Laplace du comptage microscopique

Dans l'ensemble canonique :

$$ Z=\sum_i e^{-\beta E_i} $$

Regroupons les micro-états selon leur énergie. Si $\Omega(E)$ désigne le nombre de micro-états d'énergie $E$, alors :

$$ Z=\sum_E \Omega(E)e^{-\beta E} $$

Or $\Omega(E)=\exp\left(\frac{S(E)}{k_B}\right)$, donc, en remplaçant la somme par une intégrale, à un facteur lentement variable près :

$$ Z\simeq \int dE\,\exp\left(\frac{S(E)}{k_B}-\beta E\right) $$

Pour un système macroscopique, cette exponentielle est extrêmement piquée : l'intégrale est dominée par l'énergie $E^*$ qui maximise $\frac{S(E)}{k_B}-\beta E$. La condition de maximum s'écrit :

$$ \frac{1}{k_B}\left(\frac{dS}{dE}\right)_{E^*}-\beta=0 $$

c'est-à-dire $\left(\frac{dS}{dE}\right)_{E^*}=\frac{1}{T}$. On retrouve la définition thermodynamique de la température.

La valeur dominante donne alors, à des corrections négligeables par particule près :

$$ k_B\ln Z\simeq S(E^*)-\frac{E^*}{T} $$

On reconnaît l'énergie libre $F=E^*-TS(E^*)$, donc $F\simeq -k_BT\ln Z$.

Au niveau macroscopique, passer de $S(U)$ à $F(T)=U-TS$ est une transformée de Legendre, qui échange la variable naturelle $U$ contre la température $T$. La fonction de partition en est la version microscopique, sous la forme d'une transformée de Laplace.

#### Retrouver les grandeurs macroscopiques

À partir de cette seule fonction, nous pouvons retrouver différentes grandeurs macroscopiques.

Dériver $\ln Z$ par rapport à $\beta$ fait descendre un facteur $-E_i$ dans la somme, d'où l'énergie interne moyenne :

$$ \boxed{U=-\left(\frac{\partial\ln Z}{\partial\beta}\right)_{V,N}} $$

L'énergie libre de Helmholtz, obtenue ci-dessus, s'écrit :

$$ \boxed{F=-k_BT\ln Z} $$

Comme $F=U-TS$, on en déduit l'entropie :

$$ \boxed{S=k_B(\ln Z+\beta U)} $$

La physique statistique fournit ainsi une méthode systématique pour reconstruire les propriétés thermodynamiques à partir des niveaux d'énergie microscopiques.

C'est l'un des résultats les plus puissants de cette discipline.

## 6. Fluctuations et comportement macroscopique

La description statistique ne signifie pas que les grandeurs macroscopiques sont parfaitement constantes.

Même à l'équilibre, les grandeurs microscopiques fluctuent. Dans un ensemble canonique, l'énergie moyenne est $\langle E\rangle=U$, mais l'énergie instantanée peut prendre différentes valeurs.

La fonction de partition donne aussi l'ampleur de ces fluctuations. En dérivant $\ln Z$ une deuxième fois par rapport à $\beta$, on obtient la variance de l'énergie :

$$ \frac{\partial^2\ln Z}{\partial\beta^2}=\langle E^2\rangle-\langle E\rangle^2 $$

Or $U=-\frac{\partial\ln Z}{\partial\beta}$, donc cette variance vaut aussi $-\frac{\partial U}{\partial\beta}$. Comme $\beta=\frac{1}{k_BT}$, on a $\frac{\partial}{\partial\beta}=-k_BT^2\frac{\partial}{\partial T}$, et avec $C_V=\left(\frac{\partial U}{\partial T}\right)_{V,N}$ :

$$ \boxed{ \langle E^2\rangle-\langle E\rangle^2 =k_BT^2C_V } $$

Pour un gaz, $C_V$ est de l'ordre de $Nk_B$ et $U$ de l'ordre de $Nk_BT$. L'écart-type de l'énergie est donc de l'ordre de $\sqrt{N}k_BT$, et la fluctuation relative de l'ordre de $\frac{1}{\sqrt{N}}$. Pour $N\sim 10^{23}$, cela donne environ $3\times 10^{-12}$.

Les fluctuations relatives deviennent donc très faibles lorsque le nombre de particules augmente, loin des régimes critiques où $C_V$ peut devenir très grande.

C'est pourquoi un système macroscopique semble présenter des grandeurs thermodynamiques parfaitement stables, même si sa description microscopique reste probabiliste.

À petite échelle, en revanche, ces fluctuations peuvent devenir directement observables.

Le mouvement brownien en constitue un exemple remarquable.

## 7. De la statistique à la diffusion

La physique statistique ne se limite pas à l'étude des états d'équilibre.

Elle permet également de comprendre certains phénomènes de transport.

Une marche aléatoire fournit un premier modèle élémentaire.

Supposons qu'une particule effectue des déplacements successifs, indépendants, de même longueur, dans des directions aléatoires.

Après un grand nombre de pas, sa position moyenne peut rester nulle, tandis que son écart quadratique moyen augmente.

En une dimension, en prenant l'origine à la position de départ et pour des pas indépendants de longueur $a$ et de sens équiprobables :

$$
\langle x\rangle=0
$$

En écrivant $x$ comme somme des pas, les termes croisés ont une moyenne nulle par indépendance, et il ne reste que la somme des carrés:

$$
\boxed{\langle x^2\rangle=na^2}
$$

où $n$ est le nombre de pas.

La distance quadratique moyenne parcourue vaut donc $a\sqrt{n}$. Cette croissance en racine carrée du nombre de pas constitue une première approche de la diffusion.

À une échelle plus grande, ces phénomènes conduisent aux équations de diffusion et permettent de comprendre le transport de matière, de chaleur ou de particules.

La marche aléatoire constitue donc un pont entre les comportements microscopiques et les lois macroscopiques de transport.

## 8. Les limites classiques et quantiques

Jusqu'ici, nous avons principalement considéré des systèmes décrits par la mécanique classique.

Mais les particules microscopiques obéissent en réalité aux lois de la mécanique quantique.

Lorsque les effets quantiques deviennent importants, la statistique de Boltzmann classique doit être remplacée par les statistiques quantiques :

- La statistique de Bose-Einstein pour les bosons.
- La statistique de Fermi-Dirac pour les fermions.

Cependant la fonction de partition $Z$ ne disparaît pas en mécanique quantique, la somme porte alors sur les états quantiques et ce sont les règles de comptage qui changent.

Ces deux statistiques (Bose-Einstein et Fermi-Dirac) permettent notamment de comprendre le rayonnement thermique, les gaz quantiques, la condensation de Bose-Einstein et les propriétés électroniques des solides.

La mécanique statistique constitue ainsi un lien fondamental entre mécanique classique, mécanique quantique et thermodynamique.

## Parcours d'approfondissement

Les thèmes suivants permettent de développer progressivement les différents outils de la thermodynamique statistique.

- **Marche aléatoire et diffusion** — [voir l'aspect mathématique de la marche au hasard](ThermoStatMarcheAleatoire.html) ou bien [simulez vous même une marche aléatoire en variant le nombre de pas](progjava/random_walk.html) ou encore [Voir rapidement le GIF d'une marche aléatoire](progjava/gif-marche-aleatoire.html).
- **Modèle de Brillouin** — Étudier un système de spins et comprendre comment une distribution statistique conduit à des propriétés collectives. La page de présentation du modèle reste à écrire.
- **Potentiel chimique et équilibre thermodynamique** — Comprendre les échanges de matière, les ensembles statistiques et les conditions d'équilibre. [Voir la page sur le potentiel chimique](thermodynamique-statistique-exemples-potentiel.html).
- **Gaz parfaits classiques** — Construire la fonction de partition, retrouver l'équation d'état et calculer l'énergie interne et la capacité thermique. La page reste à écrire.
- **Statistiques quantiques** — Fermions, Bosons, des statistiques différentes: [Voir un exemple avec la statistique de Bose-Einstein](ThermoStatCorpsNoir.html). Découvrir la distribution de Fermi-Dirac et ses conséquences physiques : cette page reste à écrire.
