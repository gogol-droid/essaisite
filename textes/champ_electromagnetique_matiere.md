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
\rho(t)=\rho(0)\,e^{-t/\tau},
\quad \tau=\frac{\varepsilon_0}{\sigma}.$$

La charge volumique disparaît donc exponentiellement, avec le temps
caractéristique $\tau=\varepsilon_0/\sigma$. Elle n'est pas détruite :
elle est expulsée vers la surface, où elle s'accumule. C'est ainsi que
s'établit l'équilibre électrostatique décrit plus haut.

Quelques ordres de grandeur : pour le verre, $\sigma\sim10^{-12}\,
\mathrm{S\,m^{-1}}$ donne $\tau$ de l'ordre de la dizaine de secondes.
Pour un semi-conducteur, $\sigma\sim10^{3}\,\mathrm{S\,m^{-1}}$ donne
$\tau\sim10^{-14}\,\mathrm{s}$. Pour le cuivre,
$\sigma\simeq6\times10^{7}\,\mathrm{S\,m^{-1}}$ donne formellement
$\tau\sim10^{-19}\,\mathrm{s}$.

Ce dernier nombre est trop petit pour être pris au pied de la lettre :
il est inférieur au temps entre deux collisions d'un électron dans le
métal, de l'ordre de $10^{-14}\,\mathrm{s}$. La loi d'Ohm instantanée
$\vec j=\sigma\vec E$ cesse alors d'être valable, car les électrons ont
une inertie et le courant ne s'établit pas instantanément. La vraie
redistribution dans un métal relève des oscillations de plasma, que nous
rencontrerons avec le modèle de Drude. Pour les mauvais conducteurs, en
revanche, $\tau=\varepsilon_0/\sigma$ est un temps bien réel : on l'appelle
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

On introduit le champ magnétique $\vec H$ afin de distinguer la contribution du champ liée aux courants libres de celle associée à la magnétisation de la matière :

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

## 8. Ce qu'il faut retenir

- La force de Lorentz décrit l'action des champs électriques et magnétiques sur une charge.
- Un champ électrique peut modifier l'énergie d'une particule ; un champ magnétique seul modifie sa direction de mouvement sans changer son énergie cinétique.
- Une variation du flux magnétique peut produire un champ électrique et un courant induit : c'est l'induction électromagnétique.
- Dans un conducteur, les charges mobiles permettent la circulation d'un courant ; la loi d'Ohm décrit une réponse courante dans de nombreux cas.
- Dans un diélectrique, le champ électrique déplace ou oriente légèrement les charges liées : le matériau se polarise.
- Les matériaux magnétiques réagissent au champ par l'organisation ou la modification de leurs moments magnétiques : ils se magnétisent.
- Les champs macroscopiques $\vec D$ et $\vec H$ permettent de décrire plus commodément la réponse collective de la matière, tandis que $\vec E$ et $\vec B$ restent les champs électromagnétiques fondamentaux.

Cette sous-page fait le lien entre l'électromagnétisme et les propriétés de la matière : mouvement des particules, circuits électriques, induction, capacités, matériaux isolants et matériaux magnétiques.
