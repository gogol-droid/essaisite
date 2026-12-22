# un modèle universel

## Introduction : le hasard qui produit une loi

Une particule qui reçoit des chocs dans toutes les directions, un grain de pollen agité dans l'eau, une molécule qui se déplace dans un liquide : ces situations semblent d'abord relever du désordre complet.

Pourtant, si l'on répète l'expérience un très grand nombre de fois, une loi précise apparaît. La position finale reste imprévisible dans le détail, mais sa distribution obéit à des formules simples.

C'est le principe de la **marche aléatoire** : un modèle presque trop simple, qui se révèle décrire la diffusion, le mouvement brownien, la taille des polymères et bien d'autres phénomènes.

### 1. Un modèle presque trop simple

Considérons un marcheur dans le plan. À chaque pas, il avance d'une longueur $a$ dans l'une des quatre directions du réseau carré : droite, gauche, haut ou bas, avec la même probabilité.

C'est exactement la simulation présentée plus loin, avec $a=1$.

Notons $\vec s_i$ le déplacement du pas numéro $i$. Après $n$ pas, la position est :

$$ \vec R_n=\vec s_1+\vec s_2+\cdots+\vec s_n $$

Nous faisons deux hypothèses essentielles :

- les pas sont indépendants les uns des autres ;
- aucune direction n'est favorisée, donc $\langle\vec s_i\rangle=\vec 0$.

La question est alors la suivante : après un très grand nombre de pas, à quelle distance de son point de départ le marcheur se trouve-t-il typiquement ?

### 2. Pourquoi la distance croît en racine carrée du nombre de pas

La position moyenne est immédiate :

$$ \langle\vec R_n\rangle=\vec 0 $$

Mais cela ne signifie pas que le marcheur reste près de l'origine. Il faut regarder le carré de la distance :

$$ R_n^2=\vec R_n\cdot\vec R_n=\sum_i \vec s_i^{\,2}+\sum_{i\ne j}\vec s_i\cdot\vec s_j $$

Chaque pas a pour longueur $a$, donc $\vec s_i^{\,2}=a^2$. Pour les termes croisés, l'indépendance des pas donne :

$$ \langle\vec s_i\cdot\vec s_j\rangle=\langle\vec s_i\rangle\cdot\langle\vec s_j\rangle=0 \qquad (i\ne j) $$

Il reste donc :

$$ \boxed{\langle R_n^2\rangle=na^2} $$

La distance quadratique moyenne vaut ainsi $a\sqrt{n}$. Après 10 000 pas de longueur 1, elle vaut 100, et non 10 000 : les pas se compensent en grande partie.

Remarque : la croissance en $\sqrt{n}$ est universelle. Pour un pas $\vec s$ de longueur fixée $a$, on a toujours :

$$\langle R_n^2\rangle=na^2$$

que les directions soient continues sur la sphère ou limitées aux axes du réseau. Cette partie ne dépend ni de la dimension, ni du détail de la distribution des directions, tant que les pas sont indépendants et de moyenne nulle.

> En résumé : Avec des directions continues uniformément réparties dans le plan, on obtiendrait la même chose qu'avec un quadrillage carré $\langle x^2\rangle=na^2/2$, car la variance totale $na^2$ se répartit également sur les deux coordonnées. Le réseau ne modifie que les détails de la distribution à $n$ fini, pas sa limite gaussienne.

### 3. La distribution de la distance finale

On peut aller plus loin que la seule valeur moyenne. Par le théorème central limite, après un grand nombre de pas, chaque coordonnée suit approximativement une loi gaussienne, de moyenne nulle et d'écart-type :

$$ \sigma=a\sqrt{\frac{n}{2}} $$

La densité de probabilité de la position $(x,y)$ s'écrit alors :

$$ p(x,y)=\frac{1}{2\pi\sigma^2}\exp\left(-\frac{x^2+y^2}{2\sigma^2}\right) $$

Mais ce qui nous intéresse ici, c'est la distance $r=\sqrt{x^2+y^2}$. En coordonnées polaires, l'élément d'aire vaut $r\,dr\,d\theta$ : le facteur $r$ traduit le fait qu'un anneau de rayon $r$ a une circonférence proportionnelle à $r$. En intégrant sur l'angle $\theta$, on obtient la **loi de Rayleigh** :

$$ \boxed{f(r)=\frac{r}{\sigma^2}\exp\left(-\frac{r^2}{2\sigma^2}\right)} $$

![Distribution des distances parcourues](../photos/FigDistribRandomWalk.png)

*Distance finale après 10 000 pas de longueur 1, pour 100 000 marches aléatoires sur le réseau carré. La courbe est la loi de Rayleigh, avec $\sigma=\sqrt{\langle r^2\rangle/2}=70{,}51$, à comparer à la valeur théorique $\sqrt{10000/2}\simeq70{,}71$.*

#### Note sur la simulation

On tire d'abord le nombre $h$ de pas horizontaux, qui suit une loi binomiale $\mathcal B(n,1/2)$. Parmi ces $h$ pas, le nombre de pas vers la droite suit $\mathcal B(h,1/2)$, d'où la coordonnée finale $x=2\mathcal B(h,1/2)-h$ . On procède de même en vertical avec les $n-h$ pas restants.

Cette méthode donne exactement la même distribution de la position finale que la simulation pas à pas. En revanche, elle ne fournit pas les trajectoires : pour les dessiner, il faut simuler les pas un par un, mais sur quelques marches seulement.

Pour $n=10000$ et $a=1$, on obtient :

- distance la plus probable : $\sigma\simeq70{,}7$ pas ;
- distance médiane : $\sigma\sqrt{2\ln 2}\simeq83{,}3$ pas ;
- distance moyenne : $\sigma\sqrt{\pi/2}\simeq88{,}6$ pas ;
- distance quadratique moyenne : $\sqrt{2}\sigma=100$ pas.

Le résultat le plus contre-intuitif est le premier : la position moyenne est l'origine, mais la distance finale la plus probable n'est pas zéro. Il y a tout simplement beaucoup plus de place à distance 70 de l'origine qu'à distance 1.

On peut aussi estimer la probabilité de dépasser une distance $R$ :

$$ P(r>R)=\exp\left(-\frac{R^2}{2\sigma^2}\right) $$

Selon cette approximation, la probabilité de dépasser 200 pas après 10 000 pas est d'environ 1,8 % des cas.

### 4. Du nombre de pas au temps : le coefficient de diffusion

Supposons maintenant qu'un pas dure un temps $\tau$. Après un temps $t=n\tau$ :

$$ \langle R^2\rangle=\frac{a^2}{\tau}t $$

On écrit traditionnellement, dans le plan :

$$ \boxed{\langle R^2\rangle=4Dt} $$

où $D$ est le **coefficient de diffusion**. Pour cette marche dans le plan, $D=a^2/(4\tau)$. En une dimension, on a $\langle x^2\rangle=2Dt$, et en trois dimensions $\langle R^2\rangle=6Dt$.

La densité de probabilité de trouver la particule en $(x,y)$ au temps $t$ devient :

$$ p(x,y,t)=\frac{1}{4\pi Dt}\exp\left(-\frac{x^2+y^2}{4Dt}\right) $$

Elle obéit à l'**équation de diffusion** :

$$ \frac{\partial p}{\partial t}=D\left(\frac{\partial^2 p}{\partial x^2}+\frac{\partial^2 p}{\partial y^2}\right) $$

Conséquence pratique : pour doubler la distance typique parcourue, il faut attendre quatre fois plus longtemps. La diffusion est efficace à petite échelle, mais très lente à grande distance. C'est pour cela qu'une cellule ne peut pas compter uniquement sur elle pour transporter des molécules d'un bout à l'autre.

### 5. Le mouvement brownien : voir les atomes sans les voir

En 1827, le botaniste Robert Brown observe au microscope de minuscules particules issues de grains de pollen, agitées dans l'eau d'un mouvement incessant et désordonné. Il vérifie que le phénomène existe aussi avec de la matière morte : ce n'est pas un signe de vie.

L'explication quantitative arrive en 1905 avec Albert Einstein, et indépendamment en 1906 avec Marian Smoluchowski : la particule visible reçoit les chocs des molécules invisibles du liquide. Chaque choc est minuscule, mais leur accumulation produit une marche aléatoire observable.

Le point décisif est que la théorie fait une prédiction mesurable. Pour une sphère de rayon $b$ dans un fluide de viscosité $\eta$, le coefficient de diffusion vaut :

$$ \boxed{D=\frac{k_BT}{6\pi\eta b}} $$

C'est la relation de Stokes-Einstein. Elle relie une grandeur observable, la vitesse d'étalement du mouvement brownien, à la constante de Boltzmann $k_B$, donc au nombre d'Avogadro via la constante R des gaz parfaits  $k_B=R/N_A$.

Jean Perrin réalise alors des expériences minutieuses sur des grains de résine presque identiques, en suspension dans l'eau. En mesurant leurs déplacements et leur répartition en hauteur, il obtient une valeur du nombre d'Avogadro voisine de $6\times10^{23}$ par mole, en accord avec des méthodes complètement différentes.

L'existence des atomes, encore discutée au début du XXe siècle, devient très difficile à nier. Perrin reçoit le prix Nobel de physique en 1926 pour ces travaux.

Petite précision historique : Einstein n'a pas reçu le prix Nobel pour le mouvement brownien, mais pour l'effet photoélectrique. La marche aléatoire a néanmoins servi à fortement établir la réalité des atomes, ce qui n'est pas rien.

**D'où vient la relation de Stokes-Einstein ?**

On peut la retrouver par un modèle très simple, dû à Langevin. La particule, de masse $m$, subit deux effets des molécules du liquide : une force de frottement $-\alpha\,dx/dt$, et une force aléatoire $F(t)$, de moyenne nulle, qui représente les chocs moléculaires :

$$ m\frac{d^2x}{dt^2}=F(t)-\alpha\frac{dx}{dt} $$

Sans la force aléatoire, le frottement arrêterait la particule. Sans le frottement, les chocs la chaufferaient indéfiniment. Les deux effets, de même origine microscopique, se compensent en moyenne à la température $T$.

Multiplions l'équation par $x$ et prenons la moyenne. Avec $v=dx/dt$ :

$$ m\frac{d}{dt}\langle xv\rangle=m\langle v^2\rangle-\alpha\langle xv\rangle+\langle xF(t)\rangle $$

La position ne répondant pas instantanément à un choc très bref, $\langle xF(t)\rangle=0$ dans ce modèle. L'équipartition de l'énergie donne par ailleurs $\frac12 m\langle v^2\rangle=\frac12 k_BT$.

Aux temps longs devant le temps de relaxation $m/\alpha$, le membre de gauche devient négligeable, donc $\alpha\langle xv\rangle=k_BT$. Or $\langle xv\rangle=\frac12\frac{d}{dt}\langle x^2\rangle$, d'où :

$$ \frac{d}{dt}\langle x^2\rangle=\frac{2k_BT}{\alpha} $$

En comparant à $\langle x^2\rangle=2Dt$, on obtient $D=k_BT/\alpha$. Pour une sphère de rayon $b$ dans un fluide de viscosité $\eta$, la loi de Stokes donne $\alpha=6\pi\eta b$, ce qui conduit à la relation de Stokes-Einstein annoncée plus haut.

Le lien avec la marche aléatoire est direct : en une dimension, $\langle x^2\rangle=(t/\tau)a^2$, donc $a^2/\tau=2k_BT/\alpha$. La longueur et la durée du pas effectif ne sont pas arbitraires, elles sont fixées par la température et par le frottement.

### 6. Pourquoi ce modèle est partout

La marche aléatoire réapparaît chaque fois qu'un grand nombre de petites contributions indépendantes s'additionnent.

#### Les polymères

Une chaîne de polymère idéale peut être vue comme une suite de segments orientés au hasard. Le vecteur qui relie ses deux extrémités est une somme de pas : sa longueur typique croît donc en $\sqrt{N}$, où $N$ est le nombre de segments. Les polymères réels sont plus subtils, car la chaîne ne peut pas se traverser elle-même, mais le modèle idéal reste le point de départ.

#### La biologie

Protéines, nutriments et signaux chimiques se déplacent souvent par diffusion dans les cellules. Le temps nécessaire pour parcourir une distance $L$ est de l'ordre de $L^2/D$ : excellent à l'échelle du micromètre, désastreux à l'échelle du mètre. Les organismes complexes ont donc développé des systèmes de transport actif.

#### Les algorithmes

Certaines méthodes de calcul, dites de Monte-Carlo par chaînes de Markov, explorent un espace immense en effectuant une marche aléatoire guidée par des règles d'acceptation. On échantillonne ainsi des distributions de probabilité impossibles à calculer directement.

#### L'intelligence artificielle

Les modèles de diffusion, utilisés pour générer des images, ajoutent progressivement du bruit gaussien à une image, par petites étapes, puis apprennent à inverser le processus. La parenté avec la marche aléatoire est mathématique : il ne s'agit pas d'une diffusion physique de matière, mais le formalisme est le même.

### 7. Les limites du modèle

La marche aléatoire simple suppose des pas indépendants et de longueur typique bien définie. Lorsque ces hypothèses tombent, le comportement change :

- si les pas sont corrélés, par exemple avec une tendance à continuer dans la même direction, la distance croît plus vite que $\sqrt{n}$ ;
- si de très grands sauts rares dominent, on parle de vols de Lévy ;
- dans les milieux encombrés ou désordonnés, on observe souvent une diffusion anormale, avec $\langle R^2\rangle\propto t^\alpha$ et $\alpha\ne1$.

Ces écarts ne sont pas des échecs du modèle : ils servent de diagnostic. Mesurer l'exposant $\alpha$ renseigne sur le milieu dans lequel la particule se déplace.

### À retenir

- La position moyenne d'une marche aléatoire sans direction privilégiée est nulle, mais la distance typique croît en $\sqrt{n}$.
- Dans le plan, la distance finale suit la loi de Rayleigh, et sa valeur la plus probable n'est pas zéro.
- Le passage au temps continu donne $\langle R^2\rangle=4Dt$ et l'équation de diffusion.
- Le mouvement brownien a transformé ce modèle mathématique en preuve expérimentale de l'existence des atomes.
