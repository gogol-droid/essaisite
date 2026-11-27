# Sous-page 1 — Sources des champs électromagnétiques

## 1. Charges électriques : la source du champ électrique

La charge électrique est à l'origine du champ électrique. Une charge ponctuelle immobile $q$, placée en un point, crée dans le vide un champ électrique de Coulomb :

$$\vec E(\vec r)=\frac{q}{4\pi\varepsilon_0}\frac{\vec e_r}{r^2}$$

où $\vec e_r$ est le vecteur unitaire orienté de la charge vers le point d'observation.

Pour une distribution continue de charges, décrite par la densité volumique $\rho(\vec r\,')$, le champ devient la somme des contributions de toutes les charges :

$$\vec E(\vec r)=\frac{1}{4\pi\varepsilon_0} \int \rho(\vec r\,') \frac{\vec r-\vec r\,'}{|\vec r-\vec r\,'|^3}\,dV'$$

La densité de charge $\rho$ s'exprime en coulombs par mètre cube ($\mathrm{C\,m^{-3}}$).

![Champ électrique créé par une charge ponctuelle et principe de superposition.](../photos/ShemaSousPageElectro11.png)

---

## 2. Charges en mouvement : le courant électrique

Lorsqu'une charge se déplace, son mouvement constitue un courant électrique. À l'échelle macroscopique, on décrit ce mouvement par la densité de courant $\vec j$, exprimée en ampères par mètre carré $\mathrm{A\,m^{-2}}$.

Pour un courant stationnaire, la loi de Biot-Savart permet de calculer le champ magnétique :

$$\vec B(\vec r)=\frac{\mu_0}{4\pi} \int \vec j(\vec r\,')\times \frac{\vec r-\vec r\,'}{|\vec r-\vec r\,'|^3}\,dV'$$

Dans le cas d'un fil rectiligne infiniment long parcouru par un courant $I$, à une distance $r$ du fil :

$$B(r)=\frac{\mu_0 I}{2\pi r}$$

Le champ magnétique s'enroule autour du fil. Son sens est donné par la règle de la main droite.

![Champ magnétique créé autour d'un fil parcouru par un courant.](../photos/ShemaSousPageElectro12.png)

Le courant électrique et le champ magnétique sont donc intimement liés. Mais cette relation ne se limite pas aux courants stationnaires : les charges en mouvement, même lorsqu'elles ne suivent pas un trajet fermé, produisent également des champs électromagnétiques.

---

## 3. Charges, courants et conservation de la charge électrique

La charge électrique ne peut ni apparaître ni disparaître spontanément. Elle se conserve.

Cette conservation s'exprime localement par l'équation de continuité :

$$\boxed{\frac{\partial \rho}{\partial t}+\vec\nabla\cdot\vec j=0}$$

Elle signifie que si la charge contenue dans une région diminue, c'est nécessairement parce qu'un courant net sort de cette région ; si elle augmente, un courant net y entre.

Cette relation est cohérente avec les équations de Maxwell : en prenant la divergence de l'équation d'Ampère-Maxwell et en utilisant la loi de Gauss, on retrouve précisément l'équation de continuité.

La conservation de la charge n'est donc pas une règle ajoutée arbitrairement à l'électromagnétisme : elle est directement liée à la structure de ses équations.

![Bilan local de charge et équation de continuité.](../photos/ShemaSousPageElectro13.png)

---

## 4. Le champ d'une charge en mouvement uniforme

Une charge électrique en mouvement uniforme ne rayonne pas : elle n'est pas accélérée. Pourtant, son champ électrique diffère de celui d'une charge immobile.

Le champ n'est plus isotrope. Il est renforcé dans les directions transversales au mouvement et diminué dans la direction du mouvement.

Pour une charge se déplaçant à vitesse constante $v$, le champ électrique observé dans le référentiel du laboratoire peut s'écrire :

$$\boxed{ \vec E(\vec r,t)= \frac{q}{4\pi\varepsilon_0} \frac{1-\beta^2} {(1-\beta^2\sin^2\theta)^{3/2}} \frac{\vec e_r}{r^2} }$$

avec :

- $\beta=v/c$ ;
- $\theta$, l'angle entre la vitesse de la charge et la direction charge-observateur ;
- $r$, la distance entre la position instantanée de la charge et l'observateur ;
- $\vec e_r$, le vecteur unitaire orienté de la position instantanée de la charge vers l'observateur.

Lorsque $v=0$, on retrouve le champ de Coulomb.

Lorsque $v$ approche $c$, le champ se concentre de plus en plus dans les directions perpendiculaires au mouvement. Il devient fortement comprimé dans un plan transverse.

![Déformation transverse du champ d'une charge en mouvement uniforme.](../photos/ShemaSousPageElectro14.png) 

Le champ magnétique associé à cette charge en mouvement uniforme est :

$$\boxed{\vec B=\frac{1}{c^2}\vec v\times\vec E}$$

Cette relation illustre le lien entre champs électrique et magnétique : le mouvement d'une charge électrique est associé à l'apparition d'un champ magnétique.

---

## 5. Une charge accélérée : le rayonnement électromagnétique

Lorsqu'une charge est accélérée, son champ électromagnétique évolue. Les modifications du champ ne se transmettent pas instantanément : elles se propagent à la vitesse de la lumière.

Une charge accélérée peut ainsi émettre un rayonnement électromagnétique qui transporte de l'énergie à distance.

À grande distance de la charge, le champ radiatif décroît en $1/r$, contrairement au champ électrostatique ou au champ associé au mouvement uniforme, qui décroissent en $1/r^2$.

Pour une charge ponctuelle, le champ radiatif lointain peut s'écrire :

$$\boxed{ \vec E_{\mathrm{rad}}= \frac{q}{4\pi\varepsilon_0 c^2 r} \left[\vec e_r\times(\vec e_r\times\vec a)\right]_{\mathrm{ret}} }$$

où $\vec a$ est l'accélération de la charge évaluée au temps retardé, et $\vec e_r$ la direction charge-observateur.

Le rayonnement est transverse : seule la composante de l'accélération perpendiculaire à la direction d'observation contribue au champ radiatif lointain.

Le champ magnétique radiatif est alors :

$$\boxed{\vec B_{\mathrm{rad}}=\frac{1}{c}\vec e_r\times\vec E_{\mathrm{rad}}}$$

![Rayonnement électromagnétique produit par une charge accélérée.](../photos/ShemaSousPageElectro15.png)

---

## 6. La formule de Heaviside-Feynman

La formule de Heaviside-Feynman est une expression particulièrement élégante du champ électrique créé par une charge ponctuelle en mouvement quelconque. Elle permet de réunir dans une même formule le champ de type Coulomb, les effets liés à l'évolution du mouvement et le rayonnement.

On choisit ici $\vec e_{r'}$ orienté de la charge vers l'observateur. Toutes les grandeurs sont évaluées au temps retardé $t_r$, défini implicitement par :

$$\boxed{t_r=t-\frac{r'(t_r)}{c}}$$

La formule s'écrit :

$$\boxed{ \vec E(\vec r,t)=\frac{q}{4\pi\varepsilon_0} \left[ \frac{\vec e_{r'}}{r'^2} +\frac{r'}{c}\frac{d}{dt_r} \left(\frac{\vec e_{r'}}{r'^2}\right) +\frac{1}{c^2}\frac{d^2\vec e_{r'}}{dt_r^2} \right]_{\mathrm{ret}} }$$

Les dérivées sont prises par rapport au temps retardé $t_r$, tandis que les crochets indiquent que toutes les grandeurs sont évaluées à ce temps. Cette distinction est importante : le temps retardé dépend lui-même de la position de la charge et de celle de l'observateur.

![Temps retardé et géométrie de la formule de Heaviside-Feynman.](../photos/ShemaSousPageElectro16.png)

On peut lire la formule comme une somme de trois contributions :

### Premier terme : le champ de type Coulomb

$$\frac{\vec e_{r'}}{r'^2}$$

Il rappelle le champ d'une charge ponctuelle, mais évalué à la position et au temps retardés de la charge.

### Deuxième terme : évolution du champ et retard

$$\frac{r'}{c}\frac{d}{dt_r} \left(\frac{\vec e_{r'}}{r'^2}\right)$$

Ce terme tient compte de l'évolution de la direction et de la distance entre la charge et l'observateur, ainsi que du retard de propagation. Il ne faut pas l'interpréter comme une simple correction indépendante : il participe avec les autres termes au champ exact.

### Troisième terme : variation de la direction

$$\frac{1}{c^2}\frac{d^2\vec e_{r'}}{dt_r^2}$$

Ce terme fait apparaître directement les variations de la direction charge-observateur. Il joue un rôle essentiel dans l'apparition du rayonnement, mais ne constitue pas, à lui seul et dans tous les cas, le champ radiatif : c'est la décomposition du champ total, notamment à grande distance, qui permet d'isoler rigoureusement le rayonnement.

La formule est exacte pour le mouvement arbitraire d'une charge ponctuelle. Elle est équivalente à une écriture des champs de Liénard-Wiechert, mais sous une forme particulièrement intuitive.

Le champ magnétique associé s'écrit simplement :

$$\boxed{\vec B=\frac{1}{c}\vec e_{r'}\times\vec E}$$

avec la convention de direction adoptée ici.

![Champ magnétique associé au champ électrique d'une charge en mouvement.](../photos/ShemaSousPageElectro17.png)

---

## 7. Ce qu'il faut retenir

- Les charges électriques sont les sources du champ électrique.
- Les charges en mouvement constituent des courants et sont associées à des champs magnétiques.
- La charge électrique est conservée : cette conservation est exprimée par l'équation de continuité.
- Une charge en mouvement uniforme possède un champ anisotrope, mais ne rayonne pas.
- Une charge accélérée peut émettre un rayonnement électromagnétique.
- Les champs se propagent à vitesse finie : les champs observés dépendent de l'état passé de la charge, au temps retardé.
- La formule de Heaviside-Feynman rassemble ces phénomènes dans une expression unique du champ électrique d'une charge en mouvement quelconque.

La formule de Heaviside-Feynman constitue une remarquable synthèse : le champ électromagnétique d'une charge n'est pas seulement lié à sa position, mais à l'histoire de son mouvement, transmise à l'observateur avec un retard correspondant à la vitesse de la lumière.

