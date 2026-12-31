# Interactions matière et rayonnement

Les champs électromagnétiques ne sont pas seulement produits par les charges électriques : ils agissent sur elles et modifient le comportement de la matière.

À l'échelle microscopique, ils exercent des forces sur les particules chargées. À l'échelle macroscopique, ces actions peuvent produire des courants électriques, des échauffements, des déformations, des phénomènes d'induction ou encore modifier les propriétés électriques et magnétiques des matériaux.

Nous allons partir de la force exercée sur une charge individuelle, puis examiner les phénomènes collectifs dans les conducteurs et les diélectriques.

---

## 1. La force de Lorentz

Une particule de charge $q$, se déplaçant à la vitesse $\vec v$ dans un champ électrique $\vec E$ et un champ magnétique $\vec B$, subit la force de Lorentz :

$$\boxed{\vec F=q\left(\vec E+\vec v\times\vec B\right)}$$

Cette expression rassemble l'action électrique et l'action magnétique.

### Action du champ électrique

La contribution électrique est :

$$\vec F_E=q\vec E$$

Elle peut modifier la vitesse d'une particule, donc son énergie cinétique. Le champ électrique peut fournir ou retirer de l'énergie à la particule.

### Action du champ magnétique

La contribution magnétique est :

$$\vec F_B=q\vec v\times\vec B$$

Cette force est toujours perpendiculaire à la vitesse instantanée. Elle ne travaille donc pas sur la particule :

$$\vec F_B\cdot\vec v=0$$

Un champ magnétique seul peut modifier la direction du mouvement, mais pas la valeur de la vitesse ni l'énergie cinétique d'une particule.

![action du champ magnétique sur une charge.](../photos/ShemaSousPageElectro22.png)

---

## 2. Le mouvement des charges dans les champs

### 2.1 Une charge dans un champ électrique uniforme

Dans un champ électrique uniforme et en l'absence de champ magnétique, l'équation du mouvement d'une particule est :

$$m\frac{d\vec v}{dt}=q\vec E$$

Si le champ est constant, l'accélération est constante :

$$\vec a=\frac{q}{m}\vec E$$

Une particule positive accélère dans le sens de $\vec E$ ; une particule négative accélère dans le sens opposé.

Le champ électrique peut ainsi accélérer des particules, comme dans les tubes électroniques, les accélérateurs ou certains dispositifs de spectrométrie.

![Action du champ électrique sur une charge.](../photos/ShemaSousPageElectro21.png)

### 2.2 Une charge dans un champ magnétique uniforme

Dans un champ magnétique uniforme, avec $\vec E=\vec 0$, le mouvement vérifie :

$$m\frac{d\vec v}{dt}=q\vec v\times\vec B$$

La force étant perpendiculaire à la vitesse, elle peut courber la trajectoire sans modifier la vitesse.

Si la vitesse est perpendiculaire au champ, la trajectoire est circulaire. En régime non relativiste, le rayon et la pulsation cyclotron sont :

$$\boxed{r=\frac{mv}{|q|B}\qquad\qquad \omega_c=\frac{|q|B}{m}}$$

Si la vitesse possède aussi une composante parallèle à $\vec B$, cette composante reste constante tandis que la composante perpendiculaire décrit un cercle : la trajectoire est alors hélicoïdale.

### 2.3 Champs électrique et magnétique combinés

Lorsque les deux champs sont présents, leurs actions peuvent se compenser ou se combiner. Un exemple important est celui du sélecteur de vitesse : dans une configuration où les champs sont perpendiculaires et où la particule traverse la région sans déviation, les forces électrique et magnétique se compensent.

$$q\vec E+q\vec v\times\vec B=\vec 0$$

Pour des directions adaptées, la condition sur la valeur de la vitesse est :

$$\boxed{v=\frac{E}{B}}$$

---

## 3. Induction électromagnétique

Un champ magnétique variable peut produire un champ électrique. C'est le phénomène d'induction électromagnétique découvert par Faraday.

La loi de Faraday exprime la circulation du champ électrique le long d'un contour fermé $C$ :

$$\boxed{\oint_C\vec E\cdot d\vec\ell=-\frac{d\Phi_B}{dt}}$$

Le flux magnétique à travers une surface $S$ s'écrit :

$$\Phi_B=\int_S\vec B\cdot d\vec S$$

Le signe moins est associé à la loi de Lenz : les effets du courant induit s'opposent à la variation du flux magnétique qui leur donne naissance.

Une variation du flux peut être obtenue en modifiant le champ magnétique, la surface du circuit, ou l'orientation de cette surface par rapport au champ.

### 3.1 La force électromotrice induite

Dans un circuit conducteur fermé, le champ électrique induit peut mettre les charges en mouvement et produire un courant. La force électromotrice induite (f.e.m.) est :

$$\boxed{\mathcal E=-\frac{d\Phi_B}{dt}}$$

Pour une bobine de $N$ spires identiques, si le flux traversant chaque spire est le même :

$$\mathcal E=-N\frac{d\Phi_B}{dt}$$

L'induction est à la base du fonctionnement des alternateurs, transformateurs, moteurs, plaques à induction et de nombreux capteurs.

### 3.2 Une conséquence énergétique

La loi de Lenz n'est pas une simple règle de sens. Elle traduit la cohérence avec la conservation de l'énergie : si le courant induit renforçait systématiquement la variation qui l'a créé, on pourrait obtenir une amplification spontanée de l'énergie.

Dans un générateur, il faut donc fournir un travail mécanique pour modifier le flux et produire de l'énergie électrique.

---

## 4. Les conducteurs

Un conducteur contient des charges qui peuvent se déplacer relativement facilement. Dans les métaux, une partie des électrons peut se déplacer dans le matériau et participer au courant électrique.

### 4.1 À l'équilibre électrostatique

Dans un conducteur à l'équilibre électrostatique, les charges libres se redistribuent jusqu'à ce que le champ électrique à l'intérieur du matériau soit nul :

$$\boxed{\vec E_{\mathrm{int}}=\vec 0}$$

Le potentiel électrique est alors uniforme dans le conducteur. Un excès ou un défaut de charge se place sur sa surface, dans le cas idéal de l'équilibre électrostatique.

![distribution des charges en surface d'un conducteur.](../photos/ShemaSousPageElectro23.png)

### 4.2 Un conducteur parcouru par un courant

Lorsqu'un champ électrique est appliqué à un conducteur, les charges mobiles acquièrent une vitesse moyenne de dérive. Les collisions avec le réseau et les défauts du matériau limitent cette vitesse : le courant n'augmente donc pas indéfiniment.

Dans de nombreux conducteurs et pour des conditions usuelles, on peut décrire cette réponse par la loi d'Ohm locale :

$$\boxed{\vec j=\sigma\vec E}$$

où $\sigma$ est la conductivité électrique du matériau. La résistivité est son inverse :

$$\rho_e=\frac{1}{\sigma}$$

Cette loi constitue une approximation macroscopique valable pour une large classe de matériaux et dans certaines conditions ; elle n'est pas universelle.

L'énergie électrique peut être dissipée sous forme de chaleur. La puissance dissipée par unité de volume est :

$$\boxed{p=\vec j\cdot\vec E}$$

Pour un conducteur ohmique, $p=\sigma E^2$ : c'est l'effet Joule.

### 4.3 En combien de temps l'équilibre s'établit-il ?

Supposons qu'à un instant donné, il reste une densité de charge $\rho$
dans le volume d'un conducteur homogène. Trois relations déjà rencontrées
suffisent à suivre son évolution : la conservation de la charge,

$$\frac{\partial\rho}{\partial t}+\vec\nabla\cdot\vec j=0,$$

la loi d'Ohm locale $\vec j=\sigma\vec E$, et la loi de Gauss
$\vec\nabla\cdot\vec E=\rho/\varepsilon_0$. En prenant la divergence de
la loi d'Ohm, $\sigma$ étant uniforme :

$$\vec\nabla\cdot\vec j=\sigma\,\vec\nabla\cdot\vec E
=\frac{\sigma}{\varepsilon_0}\rho.$$

Reportée dans l'équation de continuité, elle donne :

$$\boxed{\frac{\partial\rho}{\partial t}+\frac{\sigma}{\varepsilon_0}\rho=0}
\qquad\Longrightarrow\qquad
\rho(t)=\rho(0)\,e^{-t/\tau_r},
\quad \tau_r=\frac{\varepsilon_0}{\sigma}.$$

La charge volumique disparaît donc exponentiellement, avec le temps
caractéristique $\tau_r=\varepsilon_0/\sigma$. Elle n'est pas détruite :
elle est expulsée vers la surface, où elle s'accumule. C'est ainsi que
s'établit l'équilibre électrostatique décrit plus haut.

Quelques ordres de grandeur : pour le verre, $\sigma\sim10^{-12}\,
\mathrm{S\,m^{-1}}$ donne $\tau_r$ de l'ordre de la dizaine de secondes.
Pour un semi-conducteur, $\sigma\sim10^{3}\,\mathrm{S\,m^{-1}}$ donne
$\tau_r\sim10^{-14}\,\mathrm{s}$. Pour le cuivre,
$\sigma\simeq6\times10^{7}\,\mathrm{S\,m^{-1}}$ donne formellement
$\tau_r\sim10^{-19}\,\mathrm{s}$.

Ce dernier nombre est trop petit pour être pris au pied de la lettre :
il est inférieur au temps entre deux collisions d'un électron dans le
métal, de l'ordre de $10^{-14}\,\mathrm{s}$. La loi d'Ohm instantanée
$\vec j=\sigma\vec E$ cesse alors d'être valable, car les électrons ont
une inertie et le courant ne s'établit pas instantanément. La vraie
redistribution dans un métal relève des oscillations de plasma, que nous
rencontrerons avec le modèle de Drude. Pour les mauvais conducteurs, en
revanche, $\tau_r=\varepsilon_0/\sigma$ est un temps bien réel : on l'appelle
temps de relaxation diélectrique.

---

## 5. Les diélectriques

Un diélectrique est un matériau dans lequel les charges ne peuvent généralement pas se déplacer librement sur de grandes distances comme dans un conducteur. En revanche, sous l'action d'un champ électrique, les charges positives et négatives peuvent se décaler légèrement : le matériau se polarise.

Cette polarisation peut provenir :

- de la déformation des nuages électroniques et des noyaux dans les atomes ou molécules ;
- de l'orientation de dipôles moléculaires déjà présents ;
- de déplacements de charges à l'échelle microscopique dans certains matériaux.

### 5.1 Polarisation électrique

On décrit la polarisation macroscopique par le vecteur $\vec P$, défini comme le moment dipolaire électrique par unité de volume.

$$\vec P=\frac{d\vec p}{dV }$$

Dans un diélectrique linéaire, isotrope et homogène, la polarisation est proportionnelle au champ électrique :

$$\boxed{\vec P=\varepsilon_0\chi_e\vec E}$$

où $\chi_e$ est la susceptibilité électrique du matériau.

On introduit alors le champ déplacement électrique :

$$\boxed{\vec D=\varepsilon_0\vec E+\vec P}$$

Pour un diélectrique linéaire de permittivité $\varepsilon=\varepsilon_0(1+\chi_e)$ :

$$\vec D=\varepsilon\vec E$$

La permittivité décrit la réponse du matériau au champ électrique. Elle intervient notamment dans la capacité des condensateurs et dans la propagation des champs électromagnétiques dans les milieux matériels.

---

## 6. Magnétisation de la matière

La matière peut également répondre à un champ magnétique. À l'échelle microscopique, les moments magnétiques sont notamment liés aux mouvements orbitaux des électrons et à leur spin.

Sous l'action d'un champ magnétique, ces moments peuvent s'organiser ou se modifier. On décrit cette réponse macroscopique par le vecteur aimantation $\vec M$, qui représente le moment magnétique par unité de volume.

Dans un matériau magnétique simple et linéaire, on peut écrire :

$$\vec M=\chi_m\vec H$$

où $\chi_m$ est la susceptibilité magnétique. Cette relation est une approximation : les matériaux réels peuvent avoir des réponses plus complexes, notamment les ferromagnétiques, dont la réponse peut être non linéaire et dépendre de l'histoire du matériau.

On introduit le champ auxiliaire $\vec H$ afin de distinguer la contribution du champ liée aux courants libres de celle associée à la magnétisation de la matière :

$$\boxed{\vec B=\mu_0(\vec H+\vec M)}$$

Dans un matériau linéaire, isotrope et homogène, avec $\vec M=\chi_m\vec H$, on obtient :

$$\vec B=\mu_0(1+\chi_m)\vec H=\mu\vec H$$

La perméabilité magnétique $\mu$ caractérise alors la réponse du matériau au champ magnétique.

---

## 7. Charges liées, courants liés, et le statut de $\vec D$ et $\vec H$

Revenons au point de vue microscopique. Dans la matière, il n'y a pas
d'autres sources que des charges et des courants. Simplement, une partie
de ces charges est liée aux atomes et aux molécules.

La polarisation $\vec P$ résume leurs déplacements. Là où $\vec P$ varie
dans l'espace, les extrémités des dipôles ne se compensent plus, et il
apparaît une densité de charge liée :

$$\boxed{\rho_{\mathrm{liée}}=-\vec\nabla\cdot\vec P}$$

À la surface du matériau, cette charge liée devient surfacique :
$\sigma_{\mathrm{liée}}=\vec P\cdot\vec n$, où $\vec n$ est la normale
sortante. Si $\vec P$ varie dans le temps, les charges liées se déplacent,
ce qui constitue un courant de polarisation $\partial\vec P/\partial t$.

De même, l'aimantation $\vec M$ résume des courants microscopiques liés.
Leur densité volumique est :

$$\boxed{\vec j_{\mathrm{liée}}=\vec\nabla\times\vec M+\frac{\partial\vec P}{\partial t}}$$

Les équations de Maxwell gardent alors exactement la forme écrite dans la
page principale, à condition de compter toutes les charges et tous les
courants, libres et liés :

$$\vec\nabla\cdot\vec E=\frac{\rho_{\mathrm{libre}}-\vec\nabla\cdot\vec P}{\varepsilon_0}$$

$$\vec\nabla\times\vec B=\mu_0\left(\vec j_{\mathrm{libre}}
+\vec\nabla\times\vec M+\frac{\partial\vec P}{\partial t}\right)
+\mu_0\varepsilon_0\frac{\partial\vec E}{\partial t}$$

### Pourquoi les ouvrages introduisent $\vec D$ et $\vec H$

Historiquement, on a défini ces champs avant de connaître la structure
microscopique de la matière. En posant

$$\vec D=\varepsilon_0\vec E+\vec P,
\qquad \vec H=\frac{\vec B}{\mu_0}-\vec M,$$

les deux équations ci-dessus se réécrivent :

$$\vec\nabla\cdot\vec D=\rho_{\mathrm{libre}},
\qquad \vec\nabla\times\vec H=\vec j_{\mathrm{libre}}+\frac{\partial\vec D}{\partial t}.$$

C'est un réarrangement, pas une loi nouvelle : les charges liées ont
simplement changé de membre. Il peut être commode lorsque ce sont les
charges et courants libres que l'on impose, par exemple sur les armatures
d'un condensateur ou dans les spires d'une bobine, et c'est pour cela que
beaucoup d'ouvrages l'utilisent.

Mais il ne faut pas lui accorder plus qu'il ne contient. Il reste à savoir
comment $\vec P$ et $\vec M$ répondent aux champs, c'est-à-dire à écrire
les relations constitutives du matériau. Et les champs qui agissent sur
les charges, dans la force de Lorentz, sont $\vec E$ et $\vec B$. Dans
cette page, $\vec D$ et $\vec H$ sont donc mentionnés pour référence, sans
devenir l'outil principal du raisonnement.

## 8. Réponse en fréquence : oscillateurs de Lorentz et modèle de Drude

Jusqu'ici, nous avons écrit $\vec P=\varepsilon_0\chi_e\vec E$ et
$\vec j=\sigma\vec E$ comme si la matière répondait instantanément.
Ce n'est vrai qu'en régime statique ou lentement variable. Si le champ
oscille, les charges liées ont une inertie, elles ne suivent pas
exactement, et la réponse prend du retard. C'est ce retard qui produit
la dispersion et l'absorption de la lumière.

Nous étudions donc un champ harmonique de pulsation $\omega$, écrit
sous la forme $\vec E(t)=\mathrm{Re}\left[\vec{\mathcal E}\,
e^{-i\omega t}\right]$. Avec cette convention, une réponse en retard
se traduit par une susceptibilité complexe.
Choisir les champs harmoniques en $e^{-i\omega t}$ est un parti pris. Avec l’autre convention, $e^{+i\omega t}$, tous les signes des parties imaginaires se renversent. Beaucoup de confusion dans les ouvrages vient de là.

### 8.1 L'électron lié : oscillateur de Lorentz

Modélisons un électron lié à son atome comme un oscillateur harmonique
amorti, de pulsation propre $\omega_0$ et de coefficient d'amortissement
$\gamma$. Sa position $\vec x$ obéit à :

$$m\frac{d^2\vec x}{dt^2}+m\gamma\frac{d\vec x}{dt}
+m\omega_0^2\vec x=q\vec E,$$

où $q=-e$ pour un électron. Le terme en $\gamma$ résume les pertes :
collisions, rayonnement, transfert d'énergie aux autres degrés de liberté.

Le coefficient $\gamma$ a la dimension de l'inverse d'un temps. Il
mesure la rapidité avec laquelle l'oscillation perd son énergie : sans
champ appliqué, l'amplitude décroît comme $e^{-\gamma t/2}$ et
l'énergie comme $e^{-\gamma t}$. Sur la figure de la susceptibilité,
$\gamma$ fixe la largeur de la résonance : plus l'amortissement est
fort, plus le pic d'absorption est large et bas. Pour un électron lié,
cet amortissement a plusieurs origines possibles, nous le traitons ici
comme un paramètre phénoménologique.

En régime harmonique établi, $\vec x$ oscille à la même pulsation que
$\vec E$, et l'on obtient le moment dipolaire $\vec p=q\vec x$ :

$$\vec p=\frac{q^2/m}{\omega_0^2-\omega^2-i\gamma\omega}\,\vec E.$$

Le signe de $q$ a disparu : c'est $q^2$ qui compte. Pour $N$ tels
oscillateurs par unité de volume, en supposant que chacun voit le champ
macroscopique $\vec E$, la polarisation $\vec P=N\vec p$ donne la
susceptibilité :

$$\boxed{\chi_e(\omega)=
\frac{Ne^2/(\varepsilon_0 m)}
{\omega_0^2-\omega^2-i\gamma\omega}}$$

Elle est complexe. Sa partie réelle décrit la réponse en phase avec le
champ, sa partie imaginaire la réponse en quadrature, donc le retard.

Trois régimes se lisent sur cette formule. À basse fréquence,
$\omega\ll\omega_0$, on retrouve une susceptibilité réélle positive,
celle des diélectriques statiques. À haute fréquence,
$\omega\gg\omega_0$, l'électron n'a plus le temps de suivre,
$\chi_e$ tend vers zéro par valeurs négatives. Au voisinage de
$\omega_0$, c'est la résonance : la partie imaginaire passe par un
maximum, le champ cède efficacement son énergie à l'oscillateur.

![parties réélles et imaginaires de la susceptibilité.](../photos/ShemaSousPageElectro24.png)
![Im(Xe/Xo) pour différentes valeurs de a, l'amortissement élargit et écrase le pic d'absorption.](../photos/ShemaSousPageElectro25.png)

La puissance moyenne absorbée par unité de volume s'écrit, si
$\vec{\mathcal E}$ est l'amplitude complexe du champ :

$$\langle p_{\mathrm{abs}}\rangle
=\frac12\,\omega\varepsilon_0\,\mathrm{Im}\,\chi_e(\omega)\,
|\vec{\mathcal E}|^2.$$

L'absorption est donc directement mesurée par la partie imaginaire de
la susceptibilité. En pratique, un matériau possède plusieurs
résonances, et $\chi_e$ est une somme de termes de cette forme. La
mécanique quantique remplacera les $\omega_0$ par les fréquences des
transitions entre niveaux d'énergie, et pondérera chaque terme par une
force d'oscillateur, mais la structure de la formule survit.

### 8.2 L'électron libre : modèle de Drude

Dans un métal, les électrons de conduction ne sont pas liés : c'est le
cas limite $\omega_0=0$ de l'oscillateur précédent. Il ne reste que
l'inertie et les collisions. On les décrit par un temps $\tau_c$,
temps moyen entre deux collisions, pendant lequel un électron accélère
librement avant que sa vitesse de dérive ne soit effacée par un choc.
En moyenne, tout se passe comme si une force de frottement
$-m\vec v/\tau_c$ s'opposait au mouvement :

$$m\frac{d\vec v}{dt}+\frac{m}{\tau_c}\vec v=-e\vec E.$$

C'est l'équation de l'oscillateur de Lorentz avec $\omega_0=0$ et
$\gamma=1/\tau_c$ : dans le modèle de Drude, l'amortissement n'est rien
d'autre que l'inverse du temps entre collisions. Sans champ, la vitesse
de dérive décroît comme $e^{-t/\tau_c}$.

En régime harmonique, $\vec v$ et $\vec E$ oscillent à la pulsation
$\omega$, et l'équation devient
$\left(-i\omega+1/\tau_c\right)m\vec v=-e\vec E$, soit :

$$\vec v=-\frac{e\tau_c/m}{1-i\omega\tau_c}\,\vec E.$$

Le courant $\vec j=-Ne\vec v$, où $N$ est le nombre d'électrons de
conduction par unité de volume, donne alors une conductivité dépendant
de la fréquence :

$$\boxed{\sigma(\omega)=\frac{\sigma_0}{1-i\omega\tau_c}},
\qquad \sigma_0=\frac{Ne^2\tau_c}{m}.$$

Sa partie réelle,
$\mathrm{Re}\,\sigma=\sigma_0/\left(1+\omega^2\tau_c^2\right)$,
décrit le courant en phase avec le champ, donc la dissipation par effet
Joule. Sa partie imaginaire décrit le courant en quadrature, en retard
sur le champ à cause de l'inertie des électrons. À basse fréquence,
$\omega\tau_c\ll1$, on retrouve la loi d'Ohm $\vec j=\sigma_0\vec E$.
C'est cette inertie qui manquait au calcul du temps de relaxation
$\varepsilon_0/\sigma$ : le courant ne s'établit pas instantanément.

Il reste une pulsation caractéristique du gaz d'électrons libres, la
pulsation plasma. Pour la voir apparaître, déplaçons en bloc le nuage
électronique d'une distance $\xi$ par rapport aux ions positifs, supposés
fixes. Il apparaît sur les faces une charge surfacique de densité
$Ne\xi$, qui crée dans le matériau un champ de rappel
$E=Ne\xi/\varepsilon_0$, opposé au déplacement. Chaque électron obéit
alors à :

$$m\frac{d^2\xi}{dt^2}=-eE=-\frac{Ne^2}{\varepsilon_0}\xi,$$

c'est-à-dire à une oscillation collective de pulsation

$$\boxed{\omega_p^2=\frac{Ne^2}{\varepsilon_0 m}}.$$

Pour le cuivre, $N\simeq8{,}5\times10^{28}\,\mathrm{m^{-3}}$ donne
$\omega_p\simeq1{,}6\times10^{16}\,\mathrm{rad\,s^{-1}}$, soit une
longueur d'onde $\lambda_p=2\pi c/\omega_p\simeq115\,\mathrm{nm}$,
dans l'ultraviolet.

Il ne faut pas confondre $\omega_p$ et $\omega_0$. La pulsation
$\omega_0$ est celle d'un électron lié individuel, rappelé par le
potentiel de son atome : c'est une résonance d'absorption. La pulsation
$\omega_p$ est celle du gaz d'électrons libres tout entier, rappelé par
le champ électrique que son propre déplacement crée : elle ne dépend
que de la densité $N$. Les deux sont reliées par la susceptibilité de
la section précédente, que l'on peut réécrire
$\chi_e(\omega)=\omega_p^2/(\omega_0^2-\omega^2-i\gamma\omega)$ :
le numérateur mesure la force collective de la réponse, le dénominateur
dit à quelle fréquence elle résonne.

### 8.3 De la réponse du matériau à l'indice complexe

Revenons aux équations de Maxwell, écrites avec $\vec E$, $\vec B$ et
les charges liées, comme à la section précédente. Pour une onde plane
harmonique dans un milieu homogène, isotrope et non magnétique aux
fréquences considérées ( $\mu_r\simeq1$ car aux fréquences optiques vers $10^{15}\,\mathrm{Hz}$, les moments magnétiques ne 'suivent pas' ), la polarisation $\vec P=\varepsilon_0\chi_e
\vec E$ conduit à une équation de propagation de la forme :

$$\nabla^2\vec E+\frac{\omega^2}{c^2}\,
\varepsilon_r(\omega)\,\vec E=0,
\qquad \varepsilon_r(\omega)=1+\chi_e(\omega).$$

Tout se passe donc comme dans le vide, mais avec une permittivité
relative $\varepsilon_r$ complexe et dépendant de la fréquence. Pour un
conducteur, le courant $\vec j=\sigma(\omega)\vec E$ joue le même rôle
que le courant de polarisation, et l'on peut écrire de façon équivalente
$\varepsilon_r=1+i\sigma(\omega)/(\omega\varepsilon_0)$, soit pour le
modèle de Drude :

$$\boxed{\varepsilon_r(\omega)
=1-\frac{\omega_p^2}{\omega^2+i\omega/\tau_c}}$$

On définit alors l'indice complexe $\tilde n$ par :

$$\boxed{\tilde n^{\,2}=\varepsilon_r(\omega)},
\qquad \tilde n=n+i\kappa.$$

Une onde se propageant selon $z$ varie comme
$\exp\left[i(\omega/c)\tilde n z-i\omega t\right]$, c'est-à-dire :

$$\exp\left[i\frac{\omega}{c}nz-i\omega t\right]\,
\exp\left[-\frac{\omega}{c}\kappa z\right].$$

Les deux parties de l'indice ont donc des rôles distincts. La partie
réelle $n$ fixe la vitesse de phase, $c/n$ : c'est l'indice de réfraction
usuel, mais il dépend de la fréquence, c'est la dispersion. La partie
imaginaire $\kappa$ produit une atténuation exponentielle : c'est
l'absorption. L'intensité décroît comme $e^{-\alpha z}$ avec
$\alpha=2\omega\kappa/c$.

Les exemples suivent immédiatement. Dans le verre, les résonances
électroniques sont dans l'ultraviolet : dans le visible, on est sous la
résonance, $\kappa$ est négligeable, $n>1$ et décroît quand la longueur
d'onde augmente, c'est la dispersion normale, celle qui étale le spectre
dans un prisme. Dans un métal, sous la pulsation plasma,
$\varepsilon_r$ a une partie réelle négative : l'onde ne se propage pas,
elle est réfléchie et absorbée sur une faible épaisseur, c'est l'éclat
métallique. Au-dessus de $\omega_p$, le métal redevient en principe
transparent. La couleur du cuivre et de l'or vient de transitions
électroniques supplémentaires qui absorbent une partie du visible, là où
l'argent, dont les transitions sont plus hautes en fréquence, réfléchit
tout le visible et paraît blanc.

Ces modèles sont classiques, linéaires et locaux : ils supposent une
réponse proportionnelle au champ, identique dans toutes les directions,
et ne dépendant que du champ au même point. Ils ne décrivent ni
l'anisotropie des cristaux, ni les effets non linéaires des lasers
intenses. Mais ils contiennent déjà l'essentiel : un indice qui n'est
pas une constante du matériau, mais sa réponse dynamique aux champs.

## 9. Ce qu'il faut retenir

- La force de Lorentz décrit l'action des champs électriques et magnétiques sur une charge.
- Un champ électrique peut modifier l'énergie d'une particule ; un champ magnétique seul modifie sa direction de mouvement sans changer son énergie cinétique.
- Une variation du flux magnétique peut produire un champ électrique et un courant induit : c'est l'induction électromagnétique.
- Dans un conducteur, les charges mobiles permettent la circulation d'un courant ; la loi d'Ohm décrit une réponse courante dans de nombreux cas.
- Dans un diélectrique, le champ électrique déplace ou oriente légèrement les charges liées : le matériau se polarise.
- Les matériaux magnétiques réagissent au champ par l'organisation ou la modification de leurs moments magnétiques : ils se magnétisent.
- $\vec D$ et $\vec H$ sont des variables de comptabilité qui séparent charges libres et charges liées ; les champs fondamentaux restent $\vec E$ et $\vec B$.
- La réponse de la matière dépend de la fréquence : $\chi_e(\omega)$ et $\sigma(\omega)$ sont complexes, leur partie imaginaire mesure l’absorption.
- L’électron lié est un oscillateur de Lorentz de pulsation $\omega_0$, l’électron libre relève du modèle de Drude, de pulsation plasma $\omega_p$.
- L’indice $\tilde n=n+i\kappa$ condense réfraction, dispersion et absorption.

Cette sous-page fait le lien entre l'électromagnétisme et les propriétés de la matière : mouvement des particules, circuits électriques, induction, capacités, matériaux isolants et matériaux magnétiques.
