# Quand les places sont comptées

## Introduction : un gaz qui ne peut pas s'entasser

Les photons du corps noir sont des bosons : un même mode peut en contenir un nombre illimité. Les électrons font exactement l'inverse. Ce sont des fermions, et le principe d'exclusion de Pauli interdit à deux fermions d'occuper le même état quantique.

La conséquence est spectaculaire. Même à température nulle, des électrons ne peuvent pas tous tomber dans l'état d'énergie la plus basse. Ils doivent remplir les états un par un, en montant en énergie, comme des spectateurs qui remplissent les sièges d'une salle. Il en résulte une mer d'électrons déjà très énergétiques dans un métal froid, et une pression capable de soutenir une étoile morte.

C'est la statistique de Fermi-Dirac, obtenue indépendamment par Enrico Fermi et Paul Dirac en 1926.

### 1. D'où vient le signe plus ?

Considérons un état quantique d'énergie $\varepsilon$, en contact avec un réservoir à température $T$ et potentiel chimique $\mu$. Pour un fermion, deux occupations seulement sont possibles : $n=0$ ou $n=1$.

Dans l'ensemble grand canonique, leurs poids statistiques sont :

- état vide, $n=0$ : poids $1$ ;
- état occupé, $n=1$ : poids $e^{-(\varepsilon-\mu)/k_BT}$.

L'occupation moyenne est donc :

$$ \boxed{f(\varepsilon)=\frac{1}{e^{(\varepsilon-\mu)/k_BT}+1}} $$

C'est la distribution de Fermi-Dirac. Le signe $+$ au dénominateur est la signature de l'exclusion. Pour un boson, l'occupation peut valoir $n=0,1,2,\ldots$, la somme géométrique donne un signe $-$, et l'on retrouve Bose-Einstein.

Quelques lectures immédiates :

- si $\varepsilon$ est très inférieur à $\mu$, alors $f(\varepsilon)\simeq1$ : l'état est occupé ;
- si $\varepsilon$ est très supérieur à $\mu$, alors $f(\varepsilon)\simeq e^{-(\varepsilon-\mu)/k_BT}$ : on retrouve la queue de Boltzmann classique ;
- pour $\varepsilon=\mu$, on a $f=1/2$.

Le potentiel chimique $\mu$ joue donc le rôle d'une frontière entre états presque pleins et états presque vides. À basse température, cette frontière devient presque nette.

### 2. La mer de Fermi à température nulle

À $T=0$, la distribution devient un escalier parfait :

$$ f(\varepsilon)=1\quad\text{si }\varepsilon<\mu,
\qquad
f(\varepsilon)=0\quad\text{si }\varepsilon>\mu $$

On appelle alors $\mu(0)$ l'**énergie de Fermi**, notée $\varepsilon_F$. Tous les états d'énergie inférieure à $\varepsilon_F$ sont occupés, tous les autres sont vides. L'ensemble des états occupés forme la **mer de Fermi**, et sa frontière dans l'espace des impulsions est la **surface de Fermi**.

Il va falloir compter le nombre de modes accessibles à un gaz de fermions de spin $1/2$ dans un volume $V$.

### Comptons les états.

Plaçons les fermions dans un cube de côté $L$, de volume $V=L^3$. Comme une corde fixée à ses deux extrémités, une onde stationnaire doit loger un nombre entier de demi-longueurs d'onde dans la boîte :

$$ L=n\frac{\lambda}{2}, \qquad n=1,2,3,\ldots $$

En trois dimensions, chaque composante du vecteur d'onde est donc quantifiée :

$$ k_x=\frac{\pi n_x}{L}, \qquad
k_y=\frac{\pi n_y}{L}, \qquad
k_z=\frac{\pi n_z}{L} $$

avec $n_x$, $n_y$, $n_z$ entiers positifs. L'impulsion vaut $\vec p=\hbar\vec k$, et l'énergie :

$$ \varepsilon=\frac{p^2}{2m}
=\frac{\pi^2\hbar^2}{2mL^2}
\left(n_x^2+n_y^2+n_z^2\right) $$

À température nulle, on remplit les états d'énergie croissante, donc les points $(n_x,n_y,n_z)$ de plus petit rayon. Les états occupés forment une sphère dans l'espace des impulsions, de rayon $p_F$ : c'est la mer de Fermi, et sa surface $p=p_F$ est la surface de Fermi.

![Comptage des états orbitaux dans l'espace des impulsions : les états à l'intérieur de la sphère de rayon pF sont occupés à température nulle, avec deux orientations de spin possibles par état orbital.](../photos/Fig1Fermi_Dirac.png)

Il reste à compter les points. Dans l'espace des impulsions, deux valeurs voisines de $p_x$ sont séparées de $\pi\hbar/L$ : chaque état orbital occupe donc un volume élémentaire $(\pi\hbar/L)^3$, mais seulement dans l'octant positif, puisque $n_x$, $n_y$, $n_z$ sont positifs. Changer les signes de $k_x$, $k_y$, $k_z$ ne crée pas de nouveaux modes stationnaires. En dépliant les huit octants, on peut compter dans la sphère entière avec un volume élémentaire effectif huit fois plus grand :

$$ \left(\frac{2\pi\hbar}{L}\right)^3=\frac{(2\pi\hbar)^3}{V} $$

Le nombre d'états orbitaux dans la sphère est le rapport de son volume à ce volume élémentaire. En multipliant par $2$ pour les deux orientations du spin, on obtient le nombre de fermions :

$$ N=2\,\frac{V}{(2\pi\hbar)^3}\,\frac{4\pi p_F^3}{3}
=\frac{Vp_F^3}{3\pi^2\hbar^3} $$

Compter des points par un volume n'est légitime que si la sphère contient un très grand nombre de points, ce qui est le cas pour un échantillon macroscopique. Les détails des conditions aux limites, parois ou conditions périodiques, ne changent pas ce comptage en volume.

Avec la densité $n=N/V$, on inverse la relation pour obtenir l'impulsion de Fermi :

$$ p_F=\hbar(3\pi^2n)^{1/3} $$

puis l'énergie de Fermi, pour des fermions non relativistes de masse $m$ :

$$ \boxed{\varepsilon_F=\frac{\hbar^2}{2m}(3\pi^2n)^{2/3}} $$

Plus le gaz est dense, plus il faut monter haut en énergie pour loger tout le monde.

On aura aussi besoin du nombre d'états par unité d'énergie, la densité d'états $g(\varepsilon)$. Le nombre d'états d'énergie inférieure à $\varepsilon$ s'obtient en remplaçant $p_F$ par $p=\sqrt{2m\varepsilon}$ dans le comptage précédent :

$$ N(\varepsilon)=\frac{V}{3\pi^2}
\left(\frac{2m\varepsilon}{\hbar^2}\right)^{3/2} $$

En dérivant par rapport à $\varepsilon$ :

$$ g(\varepsilon)=\frac{dN}{d\varepsilon}
=\frac{V}{2\pi^2}
\left(\frac{2m}{\hbar^2}\right)^{3/2}\sqrt{\varepsilon} $$

La densité d'états croît comme $\sqrt{\varepsilon}$ : il y a davantage de places disponibles quand on monte en énergie. Ce détail aura son importance dès que la température ne sera plus nulle.

À température nulle, l'énergie totale s'obtient en sommant $\varepsilon$ sur les états occupés :

$$ U=\int_0^{\varepsilon_F}\varepsilon g(\varepsilon)\,d\varepsilon $$

Comme $g(\varepsilon)\propto\sqrt{\varepsilon}$, l'énergie moyenne par fermion est le rapport de deux intégrales en puissances de $\varepsilon$, ce qui donne $\frac{3}{5}\varepsilon_F$, donc $U=\frac35N\varepsilon_F$. À $N$ fixé, $\varepsilon_F\propto n^{2/3}\propto V^{-2/3}$, donc $U\propto V^{-2/3}$. La pression suit par $P=-(\partial U/\partial V)_N$ :

$$ P=\frac{2U}{3V}=\frac25n\varepsilon_F $$

cette **pression de dégénérescence** ne vient pas de l'agitation thermique, mais de l'impossibilité de comprimer les fermions dans les mêmes états.

On définit enfin la température de Fermi :

$$ T_F=\frac{\varepsilon_F}{k_B} $$

Ce n'est pas une température réelle du système, mais l'échelle à comparer à $T$. Si $T\ll T_F$, le gaz est dit dégénéré : il ressemble encore à sa mer de Fermi de température nulle.

### 3. Température finie : seule la surface bouge

À température finie, l'escalier s'adoucit sur une largeur d'énergie de l'ordre de $k_BT$ autour de $\mu$. Les états profonds, très au-dessous de $\varepsilon_F$, restent occupés. Les états très au-dessus restent vides. Seuls les fermions proches de la surface de Fermi peuvent changer d'état, parce qu'il y a des places libres à proximité.

C'est le point essentiel. Chauffer un gaz de Fermi dégénéré ne met pas tous les fermions en mouvement thermique. Cela ne remue qu'une couche mince à la surface de la mer.

La fraction de fermions thermiquement actifs est de l'ordre de $T/T_F$. Le potentiel chimique ne s'écarte que très peu de $\varepsilon_F$ :

$$ \mu(T)\simeq\varepsilon_F
\left[1-\frac{\pi^2}{12}\left(\frac{T}{T_F}\right)^2\right] $$

tant que $T\ll T_F$.

![Le saut à température nulle s'adoucit autour du potentiel chimique mu quand la température augmente sur une largeur de l'ordre de $k_BT$ autour de $\mu$.](../photos/Fig2Fermi_Dirac.png)

Le potentiel chimique est fixé par la conservation du nombre de particules, $N=\int_0^\infty g(\varepsilon)f(\varepsilon)\,d\varepsilon$. À basse température, le développement de Sommerfeld donne :

$$ N\simeq\int_0^\mu g(\varepsilon)\,d\varepsilon
+\frac{\pi^2}{6}(k_BT)^2g'(\mu) $$

Le terme thermique est positif parce que $g(\varepsilon)$ croît avec $\varepsilon$ : l'adoucissement de l'escalier fait gagner plus d'états au-dessus de $\mu$ qu'il n'en vide au-dessous. Pour garder $N$ constant, $\mu$ doit donc reculer. Avec $g(\varepsilon)\propto\sqrt{\varepsilon}$, on obtient :

$$ \mu(T)\simeq\varepsilon_F
\left[1-\frac{\pi^2}{12}\left(\frac{T}{T_F}\right)^2\right] $$
Pour un métal à température ambiante, $T/T_F$ vaut quelques millièmes : la courbe serait indiscernable de l'escalier à cette échelle.

### 4. Les électrons dans un métal

Les électrons de conduction d'un métal forment, en première approximation, un gaz de Fermi libre. Pour le cuivre, avec environ un électron de conduction par atome, la densité est $n\simeq8{,}5\times10^{28}\,\mathrm{m^{-3}}$. On obtient :

$$ \varepsilon_F\simeq7{,}0\ \mathrm{eV},
\qquad
T_F\simeq8{,}2\times10^4\ \mathrm{K},
\qquad
v_F\simeq1{,}6\times10^6\ \mathrm{m\,s^{-1}} $$

Autrement dit, même à température ordinaire, les électrons les plus rapides du cuivre se déplacent déjà à plus de mille kilomètres par seconde. La température ambiante, $300\,\mathrm{K}$, est minuscule devant $T_F$ : le gaz d'électrons est profondément dégénéré.

Cela résout un vieux paradoxe. Si les électrons de conduction formaient un gaz classique, leur capacité thermique vaudrait $\frac32Nk_B$, comparable à celle du réseau cristallin. On ne l'observe pas. La raison est l'exclusion : seuls les électrons proches de la surface de Fermi, une fraction de l'ordre de $T/T_F$, peuvent absorber de l'énergie thermique.

L'estimation donne une énergie thermique supplémentaire de l'ordre de $Nk_BT^2/T_F$, donc une capacité thermique proportionnelle à $T$. Le calcul précis, dû à Sommerfeld, donne :

$$ \boxed{C_{\mathrm{el}}=\frac{\pi^2}{2}Nk_B\frac{T}{T_F}=\gamma T} $$

Pour le cuivre à $300\,\mathrm{K}$, c'est environ cent fois plus petit que la prédiction classique. À basse température, la capacité thermique totale d'un métal s'écrit souvent :

$$ C=\gamma T+\beta T^3 $$

Le terme en $T$ vient des électrons, le terme en $T^3$ des vibrations du réseau. Mesurer $C/T$ en fonction de $T^2$ permet de les séparer expérimentalement.

Le modèle des électrons libres ignore les interactions et le détail des bandes d'énergie du cristal. Il donne pourtant les bons ordres de grandeur, parce que le fait dominant est statistique : presque tous les états sont bloqués par l'exclusion.

### 5. Pression de dégénérescence et naine blanche

Comprimons maintenant le gaz de Fermi. Quand $n$ augmente, $\varepsilon_F$ croît comme $n^{2/3}$, et la pression de dégénérescence comme :

$$ P=\frac{\hbar^2}{5m}(3\pi^2)^{2/3}n^{5/3} $$

Cette pression subsiste à température nulle. Elle peut donc soutenir un objet contre sa propre gravitation, sans fusion nucléaire.

C'est ce qui se passe dans une **naine blanche**, le cœur mort d'une étoile semblable au Soleil. Les noyaux de carbone et d'oxygène fournissent presque toute la masse. Les électrons, beaucoup plus légers, fournissent l'essentiel de la pression. L'équilibre entre gravitation et pression de dégénérescence donne un objet de masse comparable à celle du Soleil, mais de taille comparable à celle de la Terre.

Plus la naine blanche est massive, plus la gravitation la comprime, et plus elle est petite. Dans le régime non relativiste, le rayon décroît comme $M^{-1/3}$ : ajouter de la masse fait rétrécir l'étoile.

Mais cette issue a une limite. Quand la compression devient extrême, les électrons proches de la surface de Fermi deviennent relativistes. Leur énergie croît alors comme $pc$ plutôt que $p^2/2m$, et la pression ne croît plus que comme $n^{4/3}$. Elle devient trop molle pour suivre la gravitation.

Il existe donc une masse maximale, la **masse de Chandrasekhar**, environ :

$$ M_{\mathrm{Ch}}\simeq1{,}44\,M_\odot $$

pour une composition typique en carbone et oxygène. Au-delà, une naine blanche ne peut pas exister en équilibre. L'effondrement reprend, vers une étoile à neutrons ou, si la masse est encore plus grande, vers un trou noir.

La statistique de Fermi-Dirac fut d'ailleurs appliquée aux naines blanches dès 1926 par Ralph Fowler, l'année même de sa publication.

### 6. Bosons, fermions et limite classique

Le contraste avec les bosons peut se résumer ainsi :

- **Bosons** : plusieurs particules peuvent occuper le même état, ce qui peut favoriser une occupation macroscopique dans certaines conditions ; le signe $-$ apparaît au dénominateur. Les photons ont en outre un potentiel chimique nul, car leur nombre n'est pas conservé.
- **Fermions** : occupation $0$ ou $1$, signe $+$ au dénominateur, remplissage forcé des états jusqu'à l'énergie de Fermi.
- **Limite classique** : si toutes les occupations sont très inférieures à $1$, les deux distributions se réduisent à celle de Maxwell-Boltzmann. Les effets quantiques deviennent importants quand les particules sont assez denses ou assez froides pour se disputer les mêmes états.

Les règles d'occupation jouent un rôle central, des photons du corps noir aux électrons des métaux et des naines blanches. Le fonctionnement d'un laser exige toutefois aussi une inversion de population et un pompage extérieur : le caractère bosonique des photons ne suffit pas à l'expliquer.

### À retenir

- Un état fermionique ne peut contenir que $0$ ou $1$ particule, d'où le signe $+$ dans la distribution de Fermi-Dirac.
- À température nulle, les fermions remplissent tous les états jusqu'à l'énergie de Fermi $\varepsilon_F$.
- À température finie mais basse devant $T_F$, seuls les fermions proches de la surface de Fermi participent aux échanges thermiques.
- Dans un métal, cela donne une capacité thermique électronique proportionnelle à $T$, très inférieure à la prédiction classique.
- La pression de dégénérescence soutient les naines blanches, jusqu'à la masse limite de Chandrasekhar.
