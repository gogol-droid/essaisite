# Mécanique des fluides

## De l'hydrostatique à l'équation de Bernoulli

Un fluide n'est pas d'abord un ensemble de molécules que l'on suivrait une à une. À l'échelle qui nous intéresse ici, c'est un **milieu continu** : en chaque point de l'espace et à chaque instant, on peut définir une masse volumique, une vitesse et une pression,

$$\rho(\mathbf r,t), \qquad \mathbf v(\mathbf r,t), \qquad p(\mathbf r,t).$$

Toute la mécanique des fluides consiste alors à écrire des bilans : bilan de masse, bilan de quantité de mouvement, bilan d'énergie. Les différentes équations que nous rencontrerons (hydrostatique, Bernoulli, Navier-Stokes) ne sont pas des lois indépendantes, ce sont ces mêmes bilans, écrits sous des hypothèses de plus en plus réalistes sur les forces internes au fluide.

Le fil conducteur de cette page sera donc le suivant : commencer par un fluide au repos, puis par un fluide en mouvement mais sans frottement interne, et comprendre précisément ce que ce modèle idéal explique, et ce qu'il est incapable d'expliquer.

## 1. Deux façons de regarder un écoulement

En mécanique du point matériel, on suit une trajectoire $\mathbf r(t)$. Pour un fluide, deux descriptions sont possibles.

Dans la **description lagrangienne**, on suit une petite parcelle de fluide dans son mouvement, comme on suivrait un point matériel. Sa vitesse est la dérivée de sa position par rapport au temps.

Dans la **description eulérienne**, on se place en un point fixe de l'espace et l'on observe le fluide qui y passe. La vitesse est alors un champ $\mathbf v(\mathbf r,t)$ : elle dépend du point d'observation et de l'instant.

La description eulérienne est presque toujours la plus commode pour un fluide. Mais elle a une conséquence qu'il faut bien comprendre : une parcelle de fluide peut accélérer même si le champ de vitesse ne change pas au cours du temps. Il suffit qu'elle arrive dans une région où la vitesse est différente.

Si $\mathbf v(\mathbf r(t),t)$ est la vitesse de la parcelle qui se trouve en $\mathbf r(t)$ à l'instant $t$, son accélération s'écrit

$$\frac{D\mathbf v}{Dt} = \frac{\partial \mathbf v}{\partial t} + (\mathbf v \cdot \nabla)\mathbf v.$$

Le premier terme décrit la variation du champ de vitesse en un point fixe. Le second décrit la variation rencontrée par la parcelle parce qu'elle se déplace. On appelle $D/Dt$ la **dérivée particulaire**, ou dérivée lagrangienne.

> **À retenir**
>
> En régime stationnaire, $\partial \mathbf v/\partial t = 0$, mais l'accélération d'une parcelle n'est en général pas nulle : il reste le terme $(\mathbf v \cdot \nabla)\mathbf v$. C'est lui qui rend la mécanique des fluides non linéaire, et donc riche.

On appelle **ligne de courant** une courbe tangente en chaque point au vecteur vitesse à un instant donné. En régime stationnaire, les lignes de courant coïncident avec les trajectoires des parcelles de fluide. Ce n'est plus vrai en régime instationnaire.

*[Simulation à prévoir : des particules traversant un champ de vitesse, avec bascule entre trajectoires des particules et lignes de courant instantanées.]*

## 2. Hydrostatique : ce qu'est la pression

Commençons par le cas le plus simple : un fluide au repos.

Considérons une petite surface plane immergée dans le fluide. Le fluide situé d'un côté exerce une force sur le fluide situé de l'autre côté. Pour un fluide au repos, cette force est perpendiculaire à la surface : s'il existait une composante tangentielle, les couches de fluide glisseraient les unes sur les autres, et le fluide ne serait pas au repos.

On définit alors la **pression** $p$ par

$$d\mathbf F = -p \, dS \, \mathbf n,$$

où $\mathbf n$ est le vecteur normal à la surface. Le signe moins indique que la force est dirigée vers l'intérieur du volume considéré : un fluide pousse, il ne tire pas — du moins dans les situations ordinaires. Nous verrons plus loin, avec la capillarité et la montée de la sève dans les arbres, que cette affirmation mérite d'être nuancée.

Le point essentiel est que $p$ est un scalaire : en un point donné d'un fluide au repos, la pression est la même quelle que soit l'orientation de la surface. C'est le **principe de Pascal**.

### 2.1 Équilibre d'un volume de fluide

Considérons un petit volume de fluide au repos, soumis à son poids et aux forces de pression exercées sur sa surface. L'équilibre s'écrit

$$-\oint p \, \mathbf n \, dS + \int \rho \mathbf g \, dV = 0.$$

En transformant l'intégrale de surface en intégrale de volume, on obtient la relation locale

$$\nabla p = \rho \mathbf g.$$

Cette équation dit quelque chose de très simple : la pression augmente dans la direction du poids. Si $z$ est compté vers le haut et si $\mathbf g = -g\,\mathbf e_z$, alors

$$\frac{dp}{dz} = -\rho g.$$

Pour un liquide incompressible, $\rho$ est constant, et l'intégration donne

$$p(z) = p_0 + \rho g h,$$

où $h$ est la profondeur sous la surface libre et $p_0$ la pression à la surface, en général la pression atmosphérique.

Quelques ordres de grandeur : pour l'eau, $\rho \approx 1000\ \mathrm{kg\,m^{-3}}$, donc dix mètres d'eau correspondent à environ $10^5\ \mathrm{Pa}$, c'est-à-dire une atmosphère. Retenons ce nombre : il réapparaîtra lorsque nous nous demanderons jusqu'à quelle hauteur on peut aspirer de l'eau, et comment les arbres font monter la sève bien au-delà.

Pour l'air, au contraire, la masse volumique dépend de la pression. En supposant la température constante et l'air assimilé à un gaz parfait, on obtient une décroissance exponentielle de la pression avec l'altitude, avec une hauteur caractéristique d'environ $8\ \mathrm{km}$. C'est la raison pour laquelle la pression atmosphérique diminue sensiblement en montagne, alors qu'elle est pratiquement constante sur la hauteur d'un immeuble.

### 2.2 Le paradoxe hydrostatique

La formule $p = p_0 + \rho g h$ ne contient que la profondeur. Elle ne dépend ni de la forme du récipient, ni de la quantité totale de liquide.

La force exercée sur le fond d'un récipient ne dépend donc que de la hauteur de liquide et de la surface du fond. Un récipient évasé et un récipient resserré, remplis à la même hauteur et ayant le même fond, subissent la même force sur ce fond, alors que les poids de liquide sont différents. La différence est reprise par les forces de pression sur les parois latérales, qui ont une composante verticale.

Ce n'est pas un paradoxe de la nature, mais un paradoxe pour notre intuition qui voudrait que « plus de liquide » signifie « plus de force partout ».

### 2.3 La presse hydraulique

Si l'on applique une pression supplémentaire en un point d'un liquide incompressible enfermé, cette augmentation se transmet dans tout le liquide. Une petite force appliquée sur un petit piston peut donc équilibrer une grande force sur un grand piston :

$$\frac{F_1}{S_1} = \frac{F_2}{S_2}.$$

Il n'y a là aucune création d'énergie : le grand piston se déplace d'autant moins que sa surface est grande. Le travail est conservé, comme avec un levier. La presse hydraulique est un levier dont le bras serait le liquide lui-même.

### 2.4 La poussée d'Archimède

![La poussée d'Archimède](../photos/FigMecaFluide_Archim.png)

La poussée d'Archimède n'est pas une force supplémentaire qu'il faudrait ajouter aux forces de pression. Elle **est** la résultante des forces de pression.

Considérons un corps immergé, de volume $V$. La résultante des forces de pression sur sa surface vaut

$$\mathbf F = -\oint p \, \mathbf n \, dS = -\int_V \nabla p \, dV.$$

Or, dans le fluide au repos, $\nabla p = \rho_f \mathbf g$, où $\rho_f$ est la masse volumique du fluide. Donc

$$\mathbf F = -\rho_f V \mathbf g.$$

C'est l'opposé du poids du fluide déplacé : la poussée est verticale, dirigée vers le haut, et égale au poids du volume de fluide remplacé par le corps.

Cette démonstration montre aussi les limites du résultat : si le fluide n'est pas au repos, ou si le corps touche le fond de façon étanche, de sorte que le fluide ne peut pas exercer sa pression sous le corps, la poussée d'Archimède sous sa forme habituelle ne s'applique plus.

> **À retenir**
>
> L'hydrostatique tient en une équation, $\nabla p = \rho \mathbf g$. Pascal, le paradoxe hydrostatique, la presse hydraulique et Archimède en sont des conséquences, pas des lois séparées.

## 3. Conservation de la masse

Passons maintenant à un fluide en mouvement. La première loi à écrire n'est pas une loi de force, mais un bilan : la masse ne disparaît pas.

Considérons un volume fixe. La variation de la masse qu'il contient est égale à la masse qui entre moins la masse qui sort à travers sa surface. Localement, cela s'écrit

$$\frac{\partial \rho}{\partial t} + \nabla \cdot (\rho \mathbf v) = 0.$$

C'est l'**équation de continuité**. Elle ne contient aucune hypothèse sur les forces : elle exprime seulement la conservation de la masse.

Pour un liquide, la masse volumique est pratiquement constante : l'eau est très peu compressible. L'équation devient alors

$$\nabla \cdot \mathbf v = 0.$$

On dit que l'écoulement est **incompressible**. Cela ne signifie pas que le fluide est rigide, ni que sa vitesse est constante : cela signifie que le volume d'une parcelle de fluide ne change pas au cours de son mouvement.

### 3.1 Écoulement dans un tube

Dans un tube de section variable, en régime stationnaire, le débit volumique

$$Q = S v$$

est le même dans toutes les sections, si $v$ désigne la vitesse moyenne dans la section. Donc

$$S_1 v_1 = S_2 v_2.$$

Là où le tube se rétrécit, le fluide accélère. C'est la première moitié de l'effet Venturi. La seconde moitié — ce qui arrive à la pression — demande un bilan de quantité de mouvement ou d'énergie.

## 4. L'eau « sèche » : le fluide parfait

Nous allons maintenant faire une hypothèse forte, analogue à celle du point matériel sans frottement en mécanique classique : supposer que le fluide n'a **aucun frottement interne**. Les couches de fluide glissent les unes sur les autres sans se freiner. On parle de **fluide parfait**, ou de fluide non visqueux.

C'est une idéalisation. L'eau réelle a une viscosité, faible mais non nulle. Nous verrons que cette petite viscosité finit par changer qualitativement certains résultats. Mais commençons par le modèle simple, en gardant en tête qu'il faudra ensuite le corriger.

Dans un fluide parfait, la seule force interne est la force de pression, perpendiculaire aux surfaces, comme en hydrostatique. Appliquons la deuxième loi de Newton à une parcelle de fluide de volume $dV$ et de masse $\rho \, dV$ :

$$\rho \frac{D\mathbf v}{Dt} = -\nabla p + \rho \mathbf g.$$

En développant la dérivée particulaire, on obtient l'**équation d'Euler** :

$$\rho \left( \frac{\partial \mathbf v}{\partial t} + (\mathbf v \cdot \nabla)\mathbf v \right) = -\nabla p + \rho \mathbf g.$$

Chaque terme a un sens physique direct :

- le membre de gauche est l'inertie d'une parcelle de fluide, par unité de volume ;
- $-\nabla p$ est la force de pression par unité de volume : le fluide est poussé des régions de haute pression vers les régions de basse pression ;
- $\rho \mathbf g$ est le poids par unité de volume.

Remarquons que l'hydrostatique est contenue dans cette équation : si $\mathbf v = 0$, il reste $0 = -\nabla p + \rho \mathbf g$, c'est-à-dire $\nabla p = \rho \mathbf g$.

> **Hypothèses du modèle**
>
> Fluide parfait : pas de viscosité, donc pas de frottement interne, et pas de force tangentielle sur les parois. Le fluide peut glisser le long d'une paroi solide. Nous verrons que le fluide réel, lui, adhère à la paroi.

## 5. L'équation de Bernoulli

L'équation d'Euler est une équation vectorielle, souvent difficile à résoudre. Mais dans un cas particulier très utile, elle se ramène à une relation scalaire simple.

Supposons l'écoulement **stationnaire**, le fluide **incompressible** et **parfait**. Projetons l'équation d'Euler le long d'une ligne de courant et intégrons. On obtient

$$p + \frac{1}{2}\rho v^2 + \rho g z = \text{constante le long d'une ligne de courant}.$$

C'est l'**équation de Bernoulli**.

Chaque terme est une énergie par unité de volume :

- $p$ : le travail que peuvent fournir les forces de pression ;
- $\frac{1}{2}\rho v^2$ : l'énergie cinétique par unité de volume ;
- $\rho g z$ : l'énergie potentielle de pesanteur par unité de volume.

Bernoulli exprime donc la conservation de l'énergie mécanique d'une parcelle de fluide, ce qui est cohérent : dans un fluide parfait, il n'y a pas de frottement pour dissiper cette énergie en chaleur.

### 5.1 Les conditions d'utilisation

L'équation de Bernoulli est probablement l'équation la plus souvent utilisée hors de son domaine de validité. Rappelons ses conditions :

- écoulement stationnaire ;
- fluide incompressible ;
- viscosité négligeable ;
- la constante est la même **le long d'une ligne de courant donnée**, pas nécessairement d'une ligne de courant à l'autre.

Si l'une de ces conditions tombe, il faut revenir à un bilan plus complet. En particulier, dès que la viscosité compte — tuyaux longs, écoulements lents, proximité des parois — Bernoulli surestime systématiquement ce que l'écoulement peut faire, parce qu'il ignore les pertes d'énergie.

### 5.2 L'effet Venturi

Considérons un tube horizontal dont la section se rétrécit. Par conservation de la masse, la vitesse augmente dans le rétrécissement. Par Bernoulli, à altitude constante,

$$p + \frac{1}{2}\rho v^2 = \text{constante},$$

donc la pression diminue là où la vitesse augmente.

C'est l'**effet Venturi**. Il est utilisé dans les vaporisateurs, les trompes à eau de laboratoire, certains débitmètres, et il explique pourquoi une douche peut aspirer le rideau vers l'intérieur, ou pourquoi deux bateaux qui se croisent de près ont tendance à se rapprocher.

Il faut cependant éviter une formulation trompeuse que l'on rencontre souvent : « l'air rapide a une basse pression ». La vitesse seule ne détermine pas la pression. Ce qui est vrai, c'est que **le long d'une même ligne de courant**, dans les conditions de Bernoulli, une augmentation de vitesse s'accompagne d'une diminution de pression. Comparer deux écoulements différents, ou deux lignes de courant sans rapport, n'a pas de sens avec cette seule formule.

*[Simulation à prévoir : tube de Venturi avec curseurs pour le débit et le rapport des sections ; affichage simultané de la vitesse et de la pression le long du tube.]*

### 5.3 La formule de Torricelli

Un réservoir rempli d'eau jusqu'à une hauteur $h$ au-dessus d'un petit orifice : à quelle vitesse l'eau sort-elle ?

Appliquons Bernoulli entre un point de la surface libre, où la pression est la pression atmosphérique et la vitesse pratiquement nulle si le réservoir est large, et un point du jet à la sortie, où la pression est aussi la pression atmosphérique. Il reste

$$\frac{1}{2}\rho v^2 = \rho g h, \qquad \text{donc} \qquad v = \sqrt{2gh}.$$

C'est la **formule de Torricelli**. La vitesse de sortie est celle qu'acquerrait un corps en chute libre sur la hauteur $h$ : l'énergie potentielle de la colonne d'eau s'est convertie en énergie cinétique du jet.

### 5.4 Une mise en garde : la portance d'une aile

On explique souvent la portance d'une aile d'avion ainsi : l'air va plus vite au-dessus de l'aile, donc, par Bernoulli, la pression y est plus faible, donc l'aile est aspirée vers le haut.

La seconde partie du raisonnement est correcte : si l'air va effectivement plus vite au-dessus, la pression y est effectivement plus faible, dans les conditions où Bernoulli s'applique. Mais Bernoulli n'explique pas **pourquoi** l'air va plus vite au-dessus. L'argument parfois donné — les particules d'air séparées au bord d'attaque devraient se retrouver en même temps au bord de fuite — est faux : rien ne les y oblige, et l'expérience montre qu'elles ne le font pas.

L'explication complète demande de comprendre comment l'aile dévie l'air vers le bas et comment la circulation autour du profil s'établit, ce qui fait intervenir, de façon subtile, la viscosité au bord de fuite. Nous y reviendrons après avoir introduit la viscosité. Retenons pour l'instant qu'une équation de conservation ne remplace pas l'explication du mécanisme.

### 5.5 Le paradoxe de d'Alembert : le modèle annonce ses limites

Appliquons maintenant le fluide parfait à un obstacle plongé dans un écoulement stationnaire, par exemple une sphère ou un cylindre. Le calcul donne un résultat surprenant : la résultante des forces de pression sur l'obstacle est nulle. Pas de traînée.

C'est le **paradoxe de d'Alembert**. L'expérience dit évidemment le contraire : il faut fournir un effort pour déplacer un objet dans l'eau ou dans l'air.

Le paradoxe n'est pas une erreur de calcul. Il signale que l'hypothèse « viscosité exactement nulle » n'est pas une petite correction à la réalité, même pour l'eau ou l'air dont la viscosité est faible. Près d'une paroi, la viscosité, aussi petite soit-elle, impose au fluide réel d'adhérer à la paroi, crée une mince **couche limite**, et permet le décollement de l'écoulement et la formation d'un sillage. C'est ce sillage qui porte la traînée.

Nous avons donc besoin de deux ingrédients supplémentaires, que nous introduirons dans les sections suivantes :

- la **tension superficielle**, qui gouverne les interfaces entre fluides : gouttes, ménisques, capillarité ;
- la **viscosité**, qui gouverne le frottement interne et conduira à l'équation de Navier-Stokes.

## À suivre

- Tension superficielle, loi de Laplace, angle de contact.
- Capillarité et loi de Jurin ; pourquoi on ne peut pas aspirer l'eau à plus d'environ dix mètres, et comment les arbres dépassent cette limite.
- Viscosité, écoulement de Couette, nombre de Reynolds.
- Équation de Navier-Stokes comme bilan de quantité de mouvement.
- Deux cas simples : écoulement de Poiseuille dans un tube, traînée de Stokes sur une sphère.
- Couche limite, décollement et ouverture vers la turbulence.
