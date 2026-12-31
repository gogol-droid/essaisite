# Électromagnétisme — Des champs à la propagation

## Plan général du cours

Page principale — Le champ électromagnétique

1. Bref historique : de l'électricité et du magnétisme à Maxwell

2. Les champs électrique $\vec E$ et magnétique $\vec B$

3. Les quatre équations de Maxwell

4. Ce que nous apprennent ces équations

5. Les potentiels électromagnétiques

6. La propagation des perturbations électromagnétiques

7. L'énergie transportée par le champ

Sous-page 1 — Les sources du champ électromagnétique

- Charge électrique et champ électrique

- Courants électriques et champ magnétique

- Distribution de charges et de courants

- Formule de Heaviside-Feynman

- Exemples de configurations simples

Sous-page 2 — Le champ électromagnétique et la matière

- Force de Lorentz

- Mouvement des charges dans les champs

- Induction électromagnétique

- Conducteurs

- Diélectriques

- Polarisation et magnétisation de la matière

Sous-page 3 — Circuits électriques : des champs aux dipôles

- Approximation des régimes quasi stationnaires

- Courant, tension et puissance

- Lois de Kirchhoff

## 1. Bref historique : comment Maxwell a-t-il eu cette idée ?

## 1.1 Avant Maxwell : deux phénomènes apparemment distincts

Pendant longtemps, l'électricité et le magnétisme furent étudiés comme deux domaines séparés.

L'électricité était associée notamment :

- aux charges électriques ;

- à l'attraction et à la répulsion entre corps électrisés ;

- aux phénomènes électrostatiques.

La loi de Coulomb, établie à la fin du XVIIIe siècle, permet de décrire la force entre deux charges électriques.

Le magnétisme, lui, était associé :

- aux aimants ;

- à leurs pôles nord et sud ;

- aux forces exercées sur certains matériaux ;

- aux champs magnétiques.

À ce stade, rien ne semblait imposer que ces deux phénomènes soient profondément liés.

## 1.2 Ørsted : le courant électrique crée un champ magnétique

En 1820, Hans Christian Ørsted observe qu'un courant électrique circulant dans un fil peut dévier l'aiguille d'une boussole située à proximité.

![Une boussole déviée par le champ magnétique produit par un fil parcouru par un courant.](../photos/ShemaElectro1.png)

C'est une découverte fondamentale.

Un courant électrique, qui est un mouvement de charges, est capable de produire un phénomène magnétique.

L'électricité et le magnétisme ne sont donc pas totalement indépendants.

Cette observation conduit notamment aux travaux d'André-Marie Ampère qui établit les relations entre courants électriques et champs magnétiques.

## 1.3 Faraday : le champ devient un acteur physique

![Une variation du flux magnétique à travers une bobine induit une tension électrique.](../photos/ShemaElectro2.png)

Michael Faraday va apporter une intuition encore plus importante.

En 1831, il découvre qu'une variation du flux magnétique à travers un circuit peut produire une tension électrique.

Un aimant que l'on déplace par rapport à une bobine peut ainsi engendrer un courant.

Mais Faraday ne pense pas simplement en termes de forces agissant à distance.

Il imagine l'espace rempli de **lignes de force**, qui représentent la structure du champ et permettent de comprendre comment les influences physiques se transmettent dans l'espace.

Cette vision est particulièrement féconde :

- les charges produisent une modification du champ électrique ;

- les courants produisent une modification du champ magnétique ;

- un champ magnétique variable peut produire un champ électrique ;

- les champs possèdent une structure propre dans l'espace.

Faraday a une intuition physique remarquable, mais ne dispose pas de l'outil mathématique suffisamment puissant pour formaliser complètement cette vision.

C'est là qu'intervient Maxwell.

## 1.4 Maxwell : unifier les phénomènes électriques et magnétiques

![Le condensateur en charge met en évidence le terme de courant de déplacement : la contribution d'un champ électrique variable au champ magnétique.](../photos/ShemaElectro3.png)

James Clerk Maxwell est profondément influencé par les travaux de Faraday.

Son idée n'est pas de découvrir séparément une nouvelle loi pour l'électricité et une nouvelle loi pour le magnétisme. Il cherche plutôt à construire un cadre mathématique cohérent permettant de réunir les phénomènes déjà connus.

Il est notamment inspiré par trois idées :

- Les lignes de force de Faraday doivent correspondre à une réalité physique, et pas seulement à un moyen de visualiser les forces.

- Les phénomènes électriques et magnétiques sont intimement liés.

- Les lois physiques doivent être cohérentes entre elles, même dans des situations où les formulations initiales semblent contradictoires.

### Le problème du condensateur

Une des intuitions déterminantes de Maxwell vient de l'étude d'un condensateur en cours de charge.

Dans le fil électrique, un courant circule. Mais entre les deux armatures du condensateur, il n'y a pas de courant électrique traversant le diélectrique, alors que le champ électrique y varie pendant la charge.

Or, la loi d'Ampère relie le champ magnétique circulant autour d'un contour à l'intensité du courant traversant une surface délimitée par ce contour.

Une difficulté apparaît : selon la surface choisie, on peut considérer que cette surface traverse le fil, ou qu'elle passe entre les armatures du condensateur. On ne devrait pourtant pas obtenir deux résultats différents pour le même champ magnétique.

Maxwell résout cette incohérence en introduisant un terme supplémentaire : **la variation du champ électrique peut elle aussi contribuer à la production d'un champ magnétique.**

Ce terme sera appelé courant de déplacement. Ce n'est pas un courant de charges qui traversent nécessairement le diélectrique ; il correspond à la contribution d'un champ électrique variable.

C'est cette modification qui va permettre à la théorie de prévoir l'existence d'ondes électromagnétiques.

Maxwell comprend alors qu'une perturbation électromagnétique peut se propager dans l'espace et que la vitesse calculée pour cette propagation correspond à celle de la lumière.

Il en tire une conclusion extraordinaire : **la lumière est une onde électromagnétique.**

Cette conclusion sera confirmée expérimentalement par Heinrich Hertz dans les années 1880, lorsqu'il produit et détecte des ondes électromagnétiques.

La formulation moderne des équations de Maxwell est plus compacte que celle de Maxwell lui-même, qui utilisait un formalisme mathématique différent et davantage de composantes. La présentation en quatre équations vectorielles est celle que nous utilisons aujourd'hui.

## 2. Les champs électrique et magnétique

Avant d'écrire les équations, il faut préciser les objets qu'elles décrivent.

## 2.1 Le champ électrique $\vec E$

Le champ électrique est un champ vectoriel.

À chaque point de l'espace et à chaque instant, il associe un vecteur $\vec E$.

Il caractérise notamment l'action électrique que peut subir une charge placée en ce point.

Son unité est :
$$[\vec E]=\mathrm{V/m}$$
ou, de manière équivalente :
$$[\vec E]=\mathrm{N/C}$$
Le champ électrique peut exister même en l'absence de charges mobiles. Une charge électrique peut produire un champ électrostatique, mais un champ électrique peut également être produit par un champ magnétique variable.

## 2.2 Le champ magnétique $\vec B$

Le champ magnétique est lui aussi un champ vectoriel.
$$[\vec B]=\mathrm{T}$$
où T désigne le tesla.

Il intervient notamment dans les phénomènes liés aux courants électriques, aux aimants et aux champs électromagnétiques variables.

Contrairement au champ électrique, le champ magnétique ne se manifeste pas de la même façon sur une charge immobile : son action sur une charge dépend du mouvement de celle-ci.

Nous développerons cela dans la sous-page consacrée à l'action des champs sur la matière.

## 2.3 Le champ électromagnétique

Nous pouvons désormais considérer que l'état électromagnétique de l'espace est décrit par deux champs :
$$\boxed{\vec E(\vec r,t)\quad\text{et}\quad \vec B(\vec r,t)}$$
Ils sont généralement dépendants de la position et du temps.

La théorie de Maxwell décrit les relations entre ces deux champs, leurs sources et leur évolution.

## 3. Les quatre équations de Maxwell

Nous allons utiliser la formulation différentielle, particulièrement adaptée pour comprendre les propriétés locales des champs.

Dans cette première présentation, les équations sont écrites en unités SI, pour des charges et des courants placés dans le vide. Nous conservons les champs $\vec E$ et $\vec B$ comme champs de calcul. Les notations macroscopiques $\vec D$ et $\vec H$ seront définies dans la sous-page consacrée à la matière, sans devenir l'outil principal du raisonnement.

On utilise les constantes :
$$\varepsilon_0 \qquad \mu_0$$
qui sont respectivement la permittivité électrique et la perméabilité magnétique du vide.

## Première équation — Loi de Gauss électrique

$$\boxed{\vec\nabla\cdot\vec E=\frac{\rho}{\varepsilon_0}}$$
![Les lignes du champ électrique divergent d'une charge positive et convergent vers une charge négative.](../photos/ShemaElectro4.png)

Cette équation relie la divergence du champ électrique à la densité volumique de charge $\rho$.

La divergence traduit localement le caractère de source ou de puits d'un champ.

- Une charge positive est une source de champ électrique.

- Une charge négative est un puits de champ électrique.

En l'absence de charge dans une région :
$$\boxed{\vec\nabla\cdot\vec E=0}$$
Cela ne signifie pas que le champ électrique y est nul ! Il signifie que le champ n'y possède pas de source locale de charge.

Par exemple, un champ électrique uniforme peut parfaitement exister dans une région vide.

## Deuxième équation — Loi de Gauss pour le magnétisme

$$\boxed{\vec\nabla\cdot\vec B=0}$$
![Les lignes de champ magnétique forment des boucles sans source ni puits isolé.](../photos/ShemaElectro5.png)

Cette équation indique qu'il n'existe pas de source ou de puits isolé de champ magnétique dans la théorie classique de Maxwell.

Les lignes de champ magnétique ne commencent ni ne terminent en un point. Elles sont fermées, ou se prolongent à l'infini.

Autrement dit, on ne connaît pas de charge magnétique isolée analogue à une charge électrique.

Si l'on coupe un aimant en deux, on ne produit pas un pôle nord isolé et un pôle sud isolé : on obtient deux aimants.

Cette équation est donc très différente de la première.

Le champ électrique peut avoir une divergence non nulle, liée aux charges électriques, tandis que le champ magnétique est toujours de divergence nulle dans la théorie classique.

## Troisième équation — Loi de Faraday

$$\boxed{\vec\nabla\times\vec E =-\frac{\partial\vec B}{\partial t} }$$
![Un champ magnétique variable produit un champ électrique rotationnel : c'est l'induction de Faraday.](../photos/ShemaElectro6.png)

C'est une équation fondamentale.

Elle nous dit qu'un champ magnétique variable dans le temps produit un champ électrique dont les lignes de champ peuvent former des boucles.

Contrairement au champ électrostatique, ce champ électrique n'est pas nécessairement associé à des charges situées à ses extrémités.

Si le champ magnétique est constant :
$$\frac{\partial\vec B}{\partial t}=0$$
alors :
$$\vec\nabla\times\vec E=0$$
Le champ électrique est alors irrotationnel.

Mais si le champ magnétique varie dans le temps, le champ électrique peut posséder une circulation non nulle.

C'est le principe fondamental de l'induction électromagnétique.

## Quatrième équation — Ampère-Maxwell

$$\boxed{ \vec\nabla\times\vec B =\mu_0\vec j+ \mu_0\varepsilon_0\frac{\partial\vec E}{\partial t} }$$
![La loi d'Ampère-Maxwell relie le champ magnétique aux courants et aux variations du champ électrique.](../photos/ShemaElectro7.png)

Cette équation contient deux contributions à la circulation du champ magnétique.

### Première contribution : les courants électriques

$$\mu_0\vec j$$
Les charges en mouvement constituent un courant électrique et produisent un champ magnétique.

### Deuxième contribution : les champs électriques variables

$$\mu_0\varepsilon_0 \frac{\partial\vec E}{\partial t}$$
Même en l'absence de courant électrique, un champ électrique variable peut produire un champ magnétique.

C'est la modification essentielle apportée par Maxwell à la loi d'Ampère.

Elle permet notamment de comprendre pourquoi un champ électrique variable entre les armatures d'un condensateur contribue au champ magnétique, alors qu'aucune charge ne traverse directement le diélectrique.

## 3.5 Résumé des quatre équations

## Les équations de Maxwell

$$\boxed{\vec\nabla\cdot\vec E=\frac{\rho}{\varepsilon_0}}$$
$$\boxed{\vec\nabla\cdot\vec B=0}$$
$$\boxed{\vec\nabla\times\vec E=-\frac{\partial\vec B}{\partial t}}$$
$$\boxed{\vec\nabla\times\vec B=\mu_0\vec j+\mu_0\varepsilon_0\frac{\partial\vec E}{\partial t}}$$
Ces quatre équations constituent le cœur de l'électromagnétisme classique. Avec la loi de force de Lorentz, elles permettent de décrire les champs et leur action sur les charges.

## 4. Les conséquences fondamentales des équations de Maxwell

Ces équations ne sont pas seulement des lois qui relient des champs. Elles imposent à ces champs des propriétés géométriques et dynamiques très profondes.

Nous allons en tirer trois conséquences essentielles.

## 4.1 Le champ magnétique possède un potentiel vectoriel

Nous avons :
$$\vec\nabla\cdot\vec B=0$$
Or, une propriété mathématique importante nous dit que, dans un domaine suffisamment régulier et topologiquement simple, tout champ de divergence nulle peut être écrit comme le rotationnel d'un autre champ.

Il existe donc un champ vectoriel $\vec A$, appelé **potentiel vecteur**, tel que :
$$\boxed{\vec B=\vec\nabla\times\vec A}$$
Le potentiel vectoriel n'est pas unique. Plusieurs champs $\vec A$ peuvent produire le même champ magnétique $\vec B$.

En effet, si nous ajoutons à $\vec A$ le gradient d'une fonction quelconque $\chi$ :
$$\vec A'=\vec A+\vec\nabla\chi$$
alors :
$$\vec\nabla\times\vec A' = \vec\nabla\times\vec A+ \vec\nabla\times\vec\nabla\chi$$
Or :
$$\vec\nabla\times\vec\nabla\chi=0$$
donc :
$$\boxed{\vec\nabla\times\vec A'=\vec B}$$
Le potentiel vectoriel possède ainsi une liberté mathématique : il n'est pas entièrement déterminé par le champ magnétique.

Cette liberté sera appelée **invariance de jauge**.

Nous retrouverons cette notion plus tard, notamment en mécanique quantique, où le potentiel vectoriel possède une importance particulièrement fascinante.

## 4.2 Le potentiel électrique

Considérons maintenant la loi de Faraday :
$$\vec\nabla\times\vec E =-\frac{\partial\vec B}{\partial t}$$
Remplaçons le champ magnétique par son expression en fonction du potentiel vectoriel :
$$\vec B=\vec\nabla\times\vec A$$
Nous obtenons :
$$\vec\nabla\times\vec E = -\frac{\partial}{\partial t} \left(\vec\nabla\times\vec A\right)$$
Comme les dérivations spatiales et temporelles commutent :
$$\vec\nabla\times\vec E = -\vec\nabla\times \frac{\partial\vec A}{\partial t}$$
soit :
$$\vec\nabla\times \left( \vec E+\frac{\partial\vec A}{\partial t} \right)=0$$
Le champ entre parenthèses est donc irrotationnel.

Il peut s'écrire comme le gradient d'un potentiel scalaire. Nous introduisons alors le potentiel électrique $\varphi$ :
$$\vec E+\frac{\partial\vec A}{\partial t} =-\vec\nabla\varphi$$
Finalement :
$$\boxed{ \vec E=-\vec\nabla\varphi-\frac{\partial\vec A}{\partial t} }$$
Nous pouvons donc décrire les champs électromagnétiques à partir de deux potentiels :

## Les potentiels électromagnétiques

$$\boxed{\vec B=\vec\nabla\times\vec A}$$
$$\boxed{\vec E=-\vec\nabla\varphi-\frac{\partial\vec A}{\partial t}}$$
Le champ électrique comporte ainsi deux contributions :

- une contribution associée à la variation spatiale du potentiel scalaire ;

- une contribution associée à la variation temporelle du potentiel vectoriel.

Dans le cas électrostatique, lorsque les champs ne dépendent pas du temps, nous retrouvons simplement :
$$\boxed{\vec E=-\vec\nabla\varphi}$$
Mais dans le cas général, le potentiel vectoriel intervient aussi dans le champ électrique.

C'est une étape conceptuelle majeure : les deux champs E et B peuvent être décrits à partir de deux potentiels, un scalaire et un vectoriel.

## 4.3 La liberté de jauge

Nous avons vu que :
$$\vec B=\vec\nabla\times\vec A$$
et :
$$\vec E=-\vec\nabla\varphi- \frac{\partial\vec A}{\partial t}$$
Considérons la transformation :
$$\boxed{\vec A'=\vec A+\vec\nabla\chi}$$
Pour que le champ électrique reste également inchangé, il suffit de transformer le potentiel scalaire selon :
$$\boxed{\varphi'=\varphi-\frac{\partial\chi}{\partial t}}$$
Vérifions :
$$\begin{aligned}
\vec{E}' &= -\vec{\nabla}\varphi' - \frac{\partial \vec{A}'}{\partial t}\\
&= -\vec{\nabla}\left(\varphi - \frac{\partial\chi}{\partial t}\right)
   -\frac{\partial}{\partial t}\left(\vec{A} + \vec{\nabla}\chi\right)
\end{aligned}$$
Les termes en $\chi$ s'annulent et nous retrouvons :
$$\boxed{\vec E'=\vec E}$$
De même :
$$\boxed{\vec B'=\vec B}$$
Les potentiels peuvent donc être modifiés sans modifier les champs électromagnétiques.

Ce n'est pas simplement une commodité mathématique. La liberté de jauge deviendra une notion centrale dans les formulations modernes de la physique, notamment dans la théorie quantique des champs.

## 5. Maxwell prédit la propagation des champs électromagnétiques

C'est probablement la conséquence la plus spectaculaire de ses équations.

Nous allons nous placer dans une région de l'espace dépourvue de charges et de courants.

Nous avons donc :
$$\rho=0,\qquad \vec j=\vec 0$$
Les équations de Maxwell deviennent :
$$\vec\nabla\cdot\vec E=0$$
$$\vec\nabla\cdot\vec B=0$$
$$\vec\nabla\times\vec E =-\frac{\partial\vec B}{\partial t}$$
$$\vec\nabla\times\vec B =\mu_0\varepsilon_0 \frac{\partial\vec E}{\partial t}$$
Regardons ce que cela implique.

## 5.1 Une variation de B produit une variation de E

La loi de Faraday nous dit :
$$\vec\nabla\times\vec E =-\frac{\partial\vec B}{\partial t}$$
Un champ magnétique variable implique donc un champ électrique présentant un rotationnel non nul.

Mais la quatrième équation nous dit aussi :
$$\vec\nabla\times\vec B =\mu_0\varepsilon_0 \frac{\partial\vec E}{\partial t}$$
Un champ électrique variable implique donc un champ magnétique présentant un rotationnel non nul.

Nous avons ainsi un mécanisme de couplage :
$$\boxed{ \frac{\partial\vec B}{\partial t} \longrightarrow \vec E \longrightarrow \frac{\partial\vec E}{\partial t} \longrightarrow \vec B }$$
Attention : cette écriture représente un couplage entre les variations des champs, pas une succession temporelle stricte de création d'un champ puis de l'autre. Les deux champs évoluent simultanément.

![Les variations couplées des champs électrique et magnétique permettent la propagation d'une onde électromagnétique.](../photos/ShemaElectro8.png)

Cette structure permet à une perturbation électromagnétique de se propager dans l'espace sans avoir besoin de charges ou de courants présents localement tout au long de sa trajectoire.

## 5.2 Démonstration de l'équation de propagation

Partons de la loi de Faraday :
$$\vec\nabla\times\vec E =-\frac{\partial\vec B}{\partial t}$$
Prenons le rotationnel des deux membres :
$$\vec\nabla\times (\vec\nabla\times\vec E) =-\frac{\partial}{\partial t} (\vec\nabla\times\vec B)$$
Nous utilisons l'identité vectorielle :
$$\vec\nabla\times(\vec\nabla\times\vec E) = \vec\nabla(\vec\nabla\cdot\vec E) -\vec\nabla^2\vec E$$
Or, dans le vide :
$$\vec\nabla\cdot\vec E=0$$
Donc :
$$-\vec\nabla^2\vec E =-\frac{\partial}{\partial t} (\vec\nabla\times\vec B)$$
Utilisons maintenant la loi d'Ampère-Maxwell :
$$\vec\nabla\times\vec B = \mu_0\varepsilon_0 \frac{\partial\vec E}{\partial t}$$
Nous obtenons :
$$-\vec\nabla^2\vec E =-\mu_0\varepsilon_0 \frac{\partial^2\vec E}{\partial t^2}$$
et donc :
$$\boxed{ \vec\nabla^2\vec E -\mu_0\varepsilon_0 \frac{\partial^2\vec E}{\partial t^2} =0 }$$
C'est l'équation d'onde.

De la même manière, nous obtenons pour le champ magnétique :
$$\boxed{ \vec\nabla^2\vec B -\mu_0\varepsilon_0 \frac{\partial^2\vec B}{\partial t^2} =0 }$$

## 5.3 La vitesse de propagation

L'équation générale d'une onde se propageant à la vitesse $v$ s'écrit :
$$\vec\nabla^2\vec F -\frac{1}{v^2} \frac{\partial^2\vec F}{\partial t^2} =0$$
En comparant avec l'équation obtenue pour les champs électromagnétiques :
$$\frac{1}{v^2}=\mu_0\varepsilon_0$$
Nous trouvons donc :
$$\boxed{c=\frac{1}{\sqrt{\mu_0\varepsilon_0}}}$$
La vitesse de propagation des ondes électromagnétiques dans le vide.

En utilisant les valeurs des constantes du vide, on trouve :
$$c\simeq3,00\times10^8\ \mathrm{m/s}$$
Maxwell constate que cette vitesse est celle de la lumière.

Il en déduit que la lumière est un phénomène électromagnétique.

Cette conclusion est l'un des grands moments de l'histoire de la physique : les équations, établies à partir de phénomènes électriques et magnétiques, font apparaître naturellement un phénomène optique.

## 5.4 Structure d'une onde électromagnétique

Prenons une onde plane se propageant suivant l'axe $x$.

On peut par exemple avoir :
$$\vec E(x,t)=E_0\cos(kx-\omega t)\,\vec e_y$$
et :
$$\vec B(x,t)=B_0\cos(kx-\omega t)\,\vec e_z$$
Le champ électrique oscille selon $y$, le champ magnétique selon $z$, tandis que l'onde se propage selon $x$.

![Onde électromagnétique plane : les champs électrique et magnétique sont perpendiculaires à la direction de propagation.](../photos/ShemaElectro9.png)

Les trois directions sont perpendiculaires :
$$\boxed{\vec E\perp\vec B\perp\vec k}$$
où $\vec k$ représente le vecteur d'onde, donc la direction de propagation.

Les amplitudes des deux champs sont liées par :
$$\boxed{B_0=\frac{E_0}{c}}$$
Une onde électromagnétique dans le vide est donc une perturbation transverse associant un champ électrique et un champ magnétique oscillant, liés entre eux et se propageant à la vitesse $c$.

Cette description est celle d'une onde électromagnétique plane dans le vide. Dans les situations générales, les champs peuvent avoir des géométries et des structures plus complexes.

## 6. Les champs électromagnétiques transportent de l'énergie

Les champs électromagnétiques ne sont pas simplement un moyen de décrire les forces.

Ils peuvent transporter de l'énergie d'une région de l'espace vers une autre.

Dans le vide, la densité d'énergie électromagnétique est :
$$\boxed{ u=\frac{\varepsilon_0 E^2}{2} +\frac{B^2}{2\mu_0} }$$
Le premier terme correspond à l'énergie électrique, le second à l'énergie magnétique.

Le transport de cette énergie est décrit par le vecteur de Poynting :
$$\boxed{ \vec S=\frac{1}{\mu_0}\vec E\times\vec B }$$
Le vecteur $\vec S$ donne la direction du transport de l'énergie électromagnétique.

Pour une onde plane dans le vide :
$$\vec S\parallel\vec k$$
L'énergie transportée par une onde électromagnétique peut ainsi traverser l'espace, même en l'absence de matière.

C'est ce qui permet notamment :

- à la lumière du Soleil de nous parvenir ;

- aux ondes radio de transmettre des informations ;

- aux micro-ondes de transporter de l'énergie ;

- aux lasers de concentrer l'énergie lumineuse dans un faisceau.

## 7. Ce que nous avons réellement découvert

Reprenons le fil logique de cette première page.

## La logique de Maxwell

1: Les champs possèdent une structure spatiale.

Leurs divergences et leurs rotations sont liées aux sources et à leur évolution.

2: Le champ électrique et le champ magnétique sont couplés.

Un champ magnétique variable produit un champ électrique. Un champ électrique variable contribue à produire un champ magnétique.

3: Les champs peuvent se propager.

Ils satisfont des équations d'onde et peuvent transmettre une perturbation dans l'espace.

4: La lumière est une onde électromagnétique.

Sa vitesse est directement déterminée par les constantes électriques et magnétiques du vide.

5: Les champs possèdent de l'énergie et peuvent la transporter.

L'énergie électromagnétique n'est pas nécessairement localisée dans la matière qui a produit le champ.

L'idée la plus profonde, à mon sens, est celle-ci :

**Une charge ou un courant peut modifier l'état électromagnétique de l'espace. Cette modification n'est pas nécessairement instantanément ressentie partout. Le champ possède une dynamique propre, et une perturbation peut se propager de proche en proche sous la forme d'une onde électromagnétique.**

C'est une rupture avec l'idée naïve d'une action à distance instantanée.

## 8. Pour approfondir

Les détails des sources, des interactions avec la matière et des circuits électriques sont développés dans trois sous-pages :

[Sous-page 1 — Les sources des champs électromagnétiques](electromagnetisme-sources.html)

Comment les charges électriques et leurs mouvements produisent-ils $\vec E$ et $\vec B$ ? Cette page présente les distributions de charges, les courants, les configurations classiques et la formule de Heaviside-Feynman.

[Sous-page 2 — Le champ électromagnétique et la matière](electromagnetisme-matiere.html)

Comment les champs agissent-ils sur les charges et les matériaux ? Cette page traite de la force de Lorentz, de l'induction, des conducteurs, des diélectriques, de la polarisation et de la magnétisation.

[Sous-page 3 — Circuits électriques : des champs aux dipôles](electromagnetisme-circuits-electriques.html)

Quand peut-on remplacer les champs variables par des courants et des tensions ? Cette page présente l'approximation des régimes quasi stationnaires, la puissance des dipôles et les lois de Kirchhoff.
