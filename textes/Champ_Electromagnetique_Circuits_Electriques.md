# Courants et tensions

Dans les pages précédentes, nous avons décrit les champs $\vec E$ et $\vec B$ en chaque point de l'espace. Un circuit électrique demande une description plus simple : un courant dans chaque branche, une tension aux bornes de chaque composant. Il faut d'abord comprendre quand cette simplification est légitime.

## 1. L'approximation des régimes quasi stationnaires

Les perturbations électromagnétiques se propagent à la vitesse $c$. Dans un circuit de taille $L$, le retard de propagation d'un bout à l'autre est de l'ordre de $L/c$. Si les courants et tensions varient sur un temps caractéristique $T$ beaucoup plus long,

$$\boxed{\frac{L}{c}\ll T}\qquad\text{ou, en régime sinusoïdal,}\qquad \boxed{L\ll\lambda=\frac{c}{f}},$$

on peut négliger ce retard : à chaque instant, le circuit entier est décrit par les mêmes valeurs de courants et de tensions, comme si les champs s'ajustaient instantanément. Le rayonnement est alors négligeable. C'est l'approximation des régimes quasi stationnaires, ARQS.

Elle est excellente pour un circuit de $10\,\mathrm{cm}$ à $50\,\mathrm{Hz}$, où $\lambda\simeq6000\,\mathrm{km}$. Elle cesse d'être valable lorsque la taille du dispositif devient comparable à la longueur d'onde : on entre dans le domaine des lignes de transmission et des antennes, comme le dipôle oscillant de la page sources.

## 2. Courant, tension et puissance d'un dipôle

Un dipôle est un composant relié au circuit par deux bornes. Le courant $i$ est la charge qui traverse une section du fil par unité de temps :

$$\boxed{i=\frac{dq}{dt}}$$

Son sens de référence est choisi arbitrairement sur le schéma : si le calcul donne $i<0$, le courant réel circule en sens inverse. Dans un métal, les électrons se déplacent en sens opposé au courant conventionnel.

La tension entre deux bornes $A$ et $B$ est la différence de potentiel

$$\boxed{u_{AB}=V_A-V_B}.$$

La flèche de tension pointe vers la borne $A$, celle dont le potentiel est compté positivement. En convention récepteur, le courant entre par la borne repérée par la pointe de la flèche de tension. La puissance électrique absorbée par le dipôle vaut alors :

$$\boxed{p_{\mathrm{abs}}=u\,i}$$

Si $p_{\mathrm{abs}}>0$, le dipôle reçoit de l'énergie électrique ; si $p_{\mathrm{abs}}<0$, il en fournit, comme un générateur.

## 3. Les lois de Kirchhoff

### 3.1 Loi des nœuds : conservation de la charge

Un nœud est un point de jonction de plusieurs branches. Intégrons l'équation de continuité sur un petit volume entourant le nœud : la charge $Q$ qu'il contient varie selon

$$\frac{dQ}{dt}+\sum_k i_{k,\mathrm{sortant}}=0.$$

Dans l'ARQS, un nœud de fils n'accumule pas de charge appréciable, $dQ/dt\simeq0$. Il reste la loi des nœuds :

$$\boxed{\sum_k \varepsilon_k i_k=0}$$

avec $\varepsilon_k=+1$ pour un courant orienté sortant du nœud, $-1$ pour un courant entrant. Les accumulations de charge importantes sont localisées dans les composants prévus pour cela, les condensateurs, et comptées dans leur loi propre.

### 3.2 Loi des mailles : circulation du champ électrique

Une maille est un parcours fermé dans le circuit. La loi de Faraday donne la circulation du champ électrique le long de ce parcours :

$$\oint \vec E\cdot d\vec\ell=-\frac{d\Phi_B}{dt}.$$

La somme des chutes de potentiel le long des composants traversés est donc égale à $-d\Phi_B/dt$, où $\Phi_B$ est le flux magnétique à travers la maille. Dans le modèle des circuits localisés, ce flux est soit négligeable, soit confiné à l'intérieur des bobines, où il est pris en compte par leur tension aux bornes. La somme des tensions le long d'une maille orientée est alors nulle :

$$\boxed{\sum_k s_k u_k=0}$$

avec $s_k=+1$ si l'on traverse le composant en sens inverse de sa flèche de tension, $s_k=-1$ dans le sens de la flèche.

Cette remarque est importante : la loi des mailles n'est pas une loi fondamentale supplémentaire. C'est la loi de Faraday, dans l'approximation où le flux magnétique variable est localisé dans les composants. Si un flux extérieur variable traverse la maille, il faut revenir à $\oint\vec E\cdot d\vec\ell=-d\Phi_B/dt$.

---

## 4. Les dipôles élémentaires

Un dipôle est caractérisé par la relation entre sa tension $u$ et son courant $i$, en convention récepteur sauf mention contraire. Quatre modèles suffisent à décrire l'essentiel des circuits linéaires.

### 4.1 La résistance

Reprenons la loi d'Ohm locale de la page matière, $\vec j=\sigma\vec E$, dans un fil homogène de longueur $\ell$ et de section $S$. Le champ y est uniforme, $E=u/\ell$, et le courant $i=jS$. Donc :

$$i=\sigma S\,\frac{u}{\ell},\qquad\text{soit}\qquad \boxed{u=Ri},\qquad \boxed{R=\frac{\ell}{\sigma S}=\rho_e\frac{\ell}{S}}$$

où $\rho_e=1/\sigma$ est la résistivité. La puissance absorbée, $p_{\mathrm{abs}}=ui=Ri^2=u^2/R$, est toujours positive : elle est dissipée en chaleur, c'est l'effet Joule. La résistance ne stocke pas d'énergie, elle la convertit de façon irréversible. En pratique, $R$ dépend de la température, et certains composants, thermistances, diodes, ont une caractéristique $u(i)$ non linéaire.

### 4.2 Le générateur

Un générateur convertit une autre forme d'énergie, chimique dans une pile, mécanique dans un alternateur, en énergie électrique. Sa force électromotrice $\mathcal E$ est le travail fourni par unité de charge par les forces non électrostatiques, ou par l'induction dans le cas de l'alternateur.

Pour un générateur réel, on modélise les pertes internes par une résistance $r$ en série. Si $i_g$ est le courant sortant de la borne $+$, convention générateur, la tension aux bornes vaut :

$$\boxed{u=\mathcal E-r\,i_g}$$

À vide, $i_g=0$ et $u=\mathcal E$. En court-circuit, $u=0$ et $i_g=\mathcal E/r$, en général destructeur. La puissance convertie est $\mathcal E i_g$, dont $r i_g^2$ est perdue par effet Joule interne et $u i_g$ effectivement fournie au circuit.

Le générateur de tension idéal est la limite $r=0$ : il impose $u=\mathcal E$ quel que soit le courant. Symétriquement, un générateur de courant idéal impose $i$ quelle que soit la tension.

Branchons ce générateur sur une résistance $R$. Le courant $i$ qui sort du générateur entre dans $R$, et la tension $u$ est commune aux deux dipôles. Elle doit donc vérifier à la fois $u_R(i)=Ri$ et $u_G(i)=\mathcal E-ri$. Graphiquement, c’est l’intersection des deux caractéristiques : le point de fonctionnement.
![Modèle d’un générateur réel : source idéale $\mathcal E$ et résistance interne $r$ en série, débitant dans une charge $R$.](../photos/SousPage3Electro_Circuits.png)
![Caractéristiques $u_R(i)$ et $u_G(i)$. Leur intersection impose la même tension et le même courant : c’est le point de fonctionnement.](../photos/SousPage3Electro_Circuits2.png)

### 4.3 Le condensateur

Un condensateur est formé de deux armatures conductrices séparées par un isolant. Lorsqu'on applique une tension $u$, les armatures portent des charges opposées $+q$ et $-q$, proportionnelles à $u$ :

$$\boxed{q=Cu}$$

où $C$ est la capacité, en farads. Pour un condensateur plan d'aire $S$, d'épaisseur d'isolant $d$ et de permittivité $\varepsilon$, le champ entre armatures vaut $E=q/(\varepsilon S)$ et $u=Ed$, d'où :

$$C=\frac{\varepsilon S}{d}.$$

En convention récepteur, le courant entre par l'armature portant $+q$, donc :

$$\boxed{i=\frac{dq}{dt}=C\frac{du}{dt}}$$

Aucune charge ne traverse l'isolant : le courant dans les fils correspond à l'accumulation de charge sur les armatures, et la continuité du courant total est assurée entre armatures par le courant de déplacement de Maxwell. En régime continu établi, $du/dt=0$ : le condensateur se comporte comme un circuit ouvert.

L'énergie stockée s'obtient en chargeant progressivement, $dU=u\,dq=q\,dq/C$ :

$$\boxed{U=\frac{q^2}{2C}=\frac12 Cu^2}$$

Elle est localisée dans le champ électrique entre les armatures.

### 4.4 La bobine

Une bobine est un enroulement de fil parcouru par un courant $i$, qui crée un flux magnétique à travers ses propres spires. Le flux totalisé, somme des flux à travers chaque spire, est proportionnel à $i$ :

$$\Psi=Li,$$

où $L$ est l'inductance, en henrys. Si $i$ varie, la loi de Faraday produit une force électromotrice induite $-\,d\Psi/dt$ qui s'oppose à la variation, loi de Lenz. Pour imposer la variation, le circuit doit fournir aux bornes, en convention récepteur :

$$\boxed{u=L\frac{di}{dt}}$$

En régime continu établi, $di/dt=0$ : la bobine idéale se comporte comme un court-circuit. Une bobine réelle possède en plus la résistance de son fil.

Pour un solénoïde long de $N$ spires, de longueur $\ell$ et de section $S$, le champ intérieur vaut $B\simeq\mu_0(N/\ell)i$, le flux totalisé $\Psi\simeq NBS$, d'où :

$$L\simeq\frac{\mu_0N^2S}{\ell}.$$

Un noyau ferromagnétique multiplie approximativement $L$ par la perméabilité relative du matériau. L'énergie stockée, obtenue par $p_{\mathrm{abs}}=ui=Li\,di/dt$, est :

$$\boxed{U=\frac12 Li^2}$$

Elle est localisée dans le champ magnétique de la bobine.

### 4.5 Récapitulatif

| Dipôle | Relation en convention récepteur | Énergie | Régime continu établi |
| --- | --- | --- | --- |
| Résistance | $u=Ri$ | dissipée : $Ri^2$ | $u=Ri$ |
| Condensateur | $i=C\,du/dt$ | stockée : $\tfrac12Cu^2$ | circuit ouvert |
| Bobine | $u=L\,di/dt$ | stockée : $\tfrac12Li^2$ | court-circuit |

La résistance dissipe, le condensateur et la bobine stockent, l'un dans le champ électrique, l'autre dans le champ magnétique. C'est l'échange d'énergie entre ces deux réservoirs qui produira les oscillations des circuits LC.

---

## 5. Régimes transitoires

Lorsqu'on branche ou débranche un circuit, les tensions et courants ne prennent pas instantanément leurs valeurs finales si le circuit contient un condensateur ou une bobine. Deux grandeurs ne peuvent pas sauter, sauf courant ou tension infinis : la tension aux bornes d'un condensateur, car $i=C\,du/dt$, et le courant dans une bobine, car $u=L\,di/dt$. Ce sont elles qui fixent les conditions initiales.

### 5.1 Circuit RC : charge et décharge

Les deux montages, charge puis décharge, sont les suivants:

![La boucle bleue indique le sens de parcours choisi pour la loi des mailles, arbitraire. $i$ est réorienté dans le sens réel entre les deux schémas, pour rester positif. En décharge, le condensateur n’est donc plus en convention récepteur, d’où le signe moins dans $i=-C\,du/dt$.](../photos/SousPage3Electro_Circuits3.png)

Branchons en série un générateur idéal $\mathcal E$, une résistance $R$ et un condensateur $C$ initialement déchargé. La loi des mailles donne, avec $u$ la tension du condensateur et $i=C\,du/dt$ :

$$\mathcal E=Ri+u,\qquad\text{soit}\qquad RC\frac{du}{dt}+u=\mathcal E.$$

Le produit $\tau=RC$ a la dimension d'un temps : c'est la constante de temps du circuit. La solution, avec $u(0)=0$, est :

$$\boxed{u(t)=\mathcal E\left(1-e^{-t/\tau}\right)},\qquad i(t)=\frac{\mathcal E}{R}e^{-t/\tau}.$$

Le condensateur se charge exponentiellement, le courant décroît de même. Après quelques $\tau$, le régime continu est établi : $u=\mathcal E$, $i=0$.

![En décharge dans $R$, sans générateur, la loi des mailles donne $RC\,du/dt+u=0$, d’où $u(t)=u_0e^{-t/\tau}$. Les deux courbes sont symétriques si le condensateur a été chargé jusqu'à $\mathcal E$ et se décharge depuis $\mathcal E$. Dans les deux cas, $i=(\mathcal E/R)e^{-t/\tau}$](../photos/SousPage3Electro_Circuits4.png)

Le bilan d'énergie de la charge réserve une surprise. Le générateur fournit $\int\mathcal E i\,dt=\mathcal E\Delta q=C\mathcal E^2$. Le condensateur ne stocke que $\tfrac12C\mathcal E^2$. L'autre moitié est dissipée par effet Joule, quelle que soit la valeur de $R$ : diminuer $R$ augmente le courant mais raccourcit la charge d'autant. Si $R$ tend vers zéro, ce sont l'inductance des fils et le rayonnement, négligés dans l'ARQS, qui limitent le courant.

### 5.2 Circuit RL : établissement et décroissance du courant

Les deux montages, établissement puis décroissance libre, sont les suivants :

![Pour le condensateur, $u$ gardait son signe et $i$ s’inverse entre charge et décharge. Pour la bobine, si on retire le générateur et qu’on referme la maille bobine + $R$ sur elle-même après l’établissement du courant, c’est l’inverse : $i$ garde son sens en décroissant, et c’est $u_L$ qui change de signe, $u_L=-Ri$ pendant la décroissance contre $u_L=\mathcal E e^{-t/\tau}$ pendant l’établissement.](../photos/SousPage3Electro_Circuits5.png)

Branchons maintenant $\mathcal E$, $R$ et une bobine $L$ en série. La loi des mailles donne :

$$\mathcal E=Ri+L\frac{di}{dt},\qquad\text{soit}\qquad \frac{L}{R}\frac{di}{dt}+i=\frac{\mathcal E}{R}.$$

La constante de temps est $\tau=L/R$. Si le courant initial est nul :

$$\boxed{i(t)=\frac{\mathcal E}{R}\left(1-e^{-t/\tau}\right)},\qquad u_L(t)=\mathcal E e^{-t/\tau}.$$

En décroissance libre, générateur retiré, la loi des mailles donne $L\,di/dt+Ri=0$. Si le régime établi était atteint, $i(0)=\mathcal E/R$, donc $i(t)=(\mathcal E/R)e^{-t/\tau}$ et $u_L(t)=-\mathcal E e^{-t/\tau}$.

Le courant s'établit exponentiellement, freiné par la force électromotrice induite dans la bobine. C'est aussi pour cela qu'ouvrir brutalement un circuit inductif produit une surtension : la bobine impose la continuité de son courant, $u_L=L\,di/dt$ devient très grande si l'on force $i$ à s'annuler vite. C'est l'étincelle des interrupteurs, et le principe de la bobine d'allumage. En électronique, on évite l’arc par une diode de roue libre en parallèle sur la bobine, qui offre au courant le chemin de décroissance ; au laboratoire, un GBF en créneau joue le rôle du commutateur, son palier à zéro volt refermant la maille à travers son impédance de sortie.

### 5.3 Circuit LC : oscillations libres

Retirons la résistance et le générateur : un condensateur chargé, branché sur une bobine. Notons $q$ la charge de l'armature repérée et $i=dq/dt$ le courant qui y entre. La loi des mailles donne :

$$L\frac{di}{dt}+\frac{q}{C}=0,\qquad\text{soit}\qquad \boxed{\frac{d^2q}{dt^2}+\omega_0^2q=0},\qquad \omega_0=\frac{1}{\sqrt{LC}}.$$

C'est l'équation de l'oscillateur harmonique. Si $q(0)=q_0$ et $i(0)=0$ :

$$q(t)=q_0\cos(\omega_0t),\qquad i(t)=-q_0\omega_0\sin(\omega_0t).$$

L'énergie oscille entre les deux réservoirs, $U=q^2/(2C)+Li^2/2$ restant constante : champ électrique du condensateur quand $q$ est maximal, champ magnétique de la bobine quand $i$ est maximal, un quart de période plus tard. C'est l'analogue électrique du pendule, et le principe des circuits accordés des radios.

### 5.4 Circuit RLC série : oscillations amorties

Avec les trois dipôles en série, la loi des mailles donne, hors générateur :

$$L\frac{d^2q}{dt^2}+R\frac{dq}{dt}+\frac{q}{C}=0,
\qquad\text{soit}\qquad
\frac{d^2q}{dt^2}+2\delta\frac{dq}{dt}+\omega_0^2q=0,$$

avec $\omega_0=1/\sqrt{LC}$ et $\delta=R/(2L)$. On retrouve l'oscillateur amorti de la page matière, avec $2\delta=R/L$ dans le rôle du coefficient $\gamma$ de Lorentz. L'énergie décroît selon $dU/dt=-Ri^2$ : la résistance prélève à chaque instant la puissance Joule.

Trois régimes selon l'amortissement :

- $\delta<\omega_0$ : régime pseudo-périodique, oscillations de pulsation $\sqrt{\omega_0^2-\delta^2}$ dont l'amplitude décroît en $e^{-\delta t}$ ;
- $\delta=\omega_0$ : régime critique, retour à l'équilibre le plus rapide sans oscillation ;
- $\delta>\omega_0$ : régime apériodique, retour lent sans oscillation.

On mesure la faiblesse de l'amortissement par le facteur de qualité :

$$\boxed{Q=\frac{\omega_0}{2\delta}=\frac{1}{R}\sqrt{\frac{L}{C}}}$$

Plus $Q$ est grand, plus les oscillations persistent, et plus la résonance du régime sinusoïdal forcé, section suivante, sera aiguë.

---

## 6. Régime sinusoïdal forcé

### 6.1 Notation complexe

Alimentons un circuit linéaire par une source sinusoïdale, $\mathcal E(t)=\mathcal E_0\cos(\omega t)$. Une fois le régime transitoire éteint, toutes les tensions et tous les courants du circuit sont sinusoïdaux de même pulsation $\omega$ : ils ne diffèrent que par leur amplitude et leur phase. On les représente par des amplitudes complexes, soulignées, telles que $i(t)=\mathrm{Re}\left[\underline{i}\,e^{j\omega t}\right]$ avec $\underline{i}=I_0e^{j\varphi_i}$.

L'intérêt est que dériver revient à multiplier par $j\omega$ : si $u=L\,di/dt$, alors $\underline{u}=jL\omega\,\underline{i}$. Les équations différentielles deviennent algébriques.

### 6.2 Impédances

Pour chaque dipôle, on définit l'impédance complexe $\underline{Z}=\underline{u}/\underline{i}$, en convention récepteur. Les relations de la section 4 donnent :

$$\boxed{\underline{Z}_R=R},\qquad
\boxed{\underline{Z}_L=jL\omega},\qquad
\boxed{\underline{Z}_C=\frac{1}{jC\omega}=-\frac{j}{C\omega}}.$$

Le module de $\underline{Z}$ donne le rapport des amplitudes, $U_0=|\underline{Z}|I_0$, et son argument donne l'avance de phase de la tension sur le courant. Pour la résistance, tension et courant sont en phase. Pour la bobine, la tension avance de $\pi/2$ sur le courant : il faut d'abord appliquer une tension pour faire croître $i$. Pour le condensateur, la tension retarde de $\pi/2$ : il faut d'abord un courant pour charger les armatures.

Les impédances s'ajoutent en série, et leurs inverses s'ajoutent en parallèle, exactement comme les résistances. Toute l'algèbre des circuits résistifs se transpose donc au régime sinusoïdal, au prix de nombres complexes.

### 6.3 Résonance du circuit RLC série

Pour $R$, $L$, $C$ en série alimentés par $\mathcal E(t)=\mathcal E_0\cos(\omega t)$ :

$$\underline{Z}=R+j\left(L\omega-\frac{1}{C\omega}\right),
\qquad
\underline{i}=\frac{\mathcal E_0}{\underline{Z}}.$$

L'amplitude du courant, $I_0=\mathcal E_0/|\underline{Z}|$, est maximale quand la partie imaginaire s'annule, c'est-à-dire à la pulsation propre déjà rencontrée en régime libre :

$$\boxed{\omega_0=\frac{1}{\sqrt{LC}}}.$$

C'est la résonance. L'impédance y est minimale et réelle, $\underline{Z}=R$, le courant est maximal, $I_0=\mathcal E_0/R$, et en phase avec la source. Les tensions aux bornes de la bobine et du condensateur sont égales en amplitude et opposées en phase : elles se compensent exactement. Chacune vaut pourtant

$$U_{L,0}=L\omega_0 I_0=Q\,\mathcal E_0,
\qquad
U_{C,0}=\frac{I_0}{C\omega_0}=Q\,\mathcal E_0,$$

où $Q=(1/R)\sqrt{L/C}$ est le facteur de qualité de la section 5.4. Si $Q$ est grand, les tensions internes dépassent largement celle du générateur : c'est la surtension à la résonance, utile dans les circuits accordés, dangereuse si on l'oublie.

La largeur de la résonance, entre les pulsations où $I_0$ tombe à $I_{0,\max}/\sqrt{2}$, vaut $\Delta\omega=R/L=\omega_0/Q$. Le même $Q$ mesure donc trois choses : la persistance des oscillations libres, l'acuité de la résonance, et le rapport de surtension.

![Amplitude réduite du courant, $I_0/(\mathcal E_0/R)$, en fonction de $\omega/\omega_0$, pour $Q=1$, $3$ et $10$. Chaque courbe est normalisée par sa valeur à la résonance : le graphe compare les largeurs, $\Delta\omega=\omega_0/Q$, pas les hauteurs.](../photos/SousPage3Electro_Circuits6.png)

[On peut explorer les ordres de grandeur avec cette simulation](progjava/Resonnance_RLC.html)

### 6.4 Analogie mécanique

Le circuit RLC série est l'analogue exact de l'oscillateur mécanique forcé étudié dans la page [oscillateur harmonique](mecanique-classique-exemples-oscillateur.html), $m\ddot x+\alpha\dot x+kx=F_0\cos(\omega t)$. En écrivant l'équation du circuit pour la charge $q$ de l'armature repérée, avec $i=\dot q$ :

$$L\ddot q+R\dot q+\frac{q}{C}=\mathcal E_0\cos(\omega t).$$

La correspondance terme à terme est :

| Mécanique | Circuit RLC |
| --- | --- |
| Déplacement $x$ | Charge $q$ |
| Vitesse $\dot x$ | Courant $i$ |
| Masse $m$ | Inductance $L$ |
| Frottement visqueux $\alpha$ | Résistance $R$ |
| Raideur $k$ | Inverse de capacité $1/C$ |
| Force appliquée $F$ | Force électromotrice $\mathcal E$ |
| Quantité de mouvement $m\dot x$ | Flux totalisé $Li$ |
| Énergie cinétique $\tfrac12 m\dot x^2$ | Énergie magnétique $\tfrac12 Li^2$ |
| Énergie potentielle $\tfrac12 kx^2$ | Énergie électrique $q^2/(2C)$ |

La pulsation propre $\omega_0=\sqrt{k/m}$ devient $1/\sqrt{LC}$, et le coefficient d'amortissement $\gamma=\alpha/(2m)$ de la page mécanique correspond au $\delta=R/(2L)$ de la section 5.4. L'impédance mécanique, rapport de la force à la vitesse, $\alpha+j(m\omega-k/\omega)$, correspond de même à $\underline{Z}=R+j(L\omega-1/(C\omega))$.

Une nuance de lecture : la page mécanique trace l'amplitude du déplacement $X(\omega)$, dont le maximum est légèrement décalé sous $\omega_0$, à $\omega_r=\sqrt{\omega_0^2-2\gamma^2}$. L'analogue électrique du déplacement est la charge $q$, ou la tension du condensateur $u_C=q/C$ : leur amplitude culmine aussi légèrement sous $\omega_0$. En revanche le courant $i$, analogue de la vitesse, culmine exactement à $\omega_0$, comme la vitesse de l'oscillateur mécanique. C'est pour cela que la résonance en courant de la section précédente est centrée sur $\omega_0$ alors que le pic de déplacement de la page mécanique ne l'est pas tout à fait.

### 6.5 Puissance moyenne

La puissance instantanée absorbée par un dipôle, $p(t)=u(t)i(t)$, oscille à la pulsation $2\omega$. Sa moyenne sur une période vaut, avec $\varphi$ l'avance de phase de $u$ sur $i$ :

$$\boxed{\langle p\rangle=\frac12 U_0I_0\cos\varphi
=U_{\mathrm{eff}}I_{\mathrm{eff}}\cos\varphi}.$$

Le facteur $\cos\varphi$ est le facteur de puissance. Pour une bobine ou un condensateur idéaux, $\varphi=\pm\pi/2$ et la puissance moyenne est nulle : l'énergie fait des allers-retours entre le générateur et le champ magnétique ou électrique, sans dissipation. Seule la partie résistive consomme en moyenne, $\langle p\rangle=\tfrac12 RI_0^2$ pour une résistance parcourue par un courant d'amplitude $I_0$.

### 6.6 Un exemple : le filtre RC passe-bas

Prenons $R$ et $C$ en série, la tension d'entrée aux bornes de l'ensemble, la tension de sortie aux bornes du condensateur. Le diviseur de tension en impédances complexes donne la fonction de transfert :

$$\underline{H}(\omega)=\frac{\underline{u}_s}{\underline{u}_e}
=\frac{1}{1+jRC\omega}.$$

À basse fréquence, $\underline{H}\simeq1$ : le signal passe. À haute fréquence, $|\underline{H}|\simeq1/(RC\omega)$ : le signal est atténué et retardé. La transition se fait à la pulsation de coupure $\omega_c=1/(RC)=1/\tau$, où $|\underline{H}|=1/\sqrt{2}$ et la phase vaut $-\pi/4$. On retrouve la constante de temps du régime transitoire : un circuit lent à se charger est un circuit qui ne suit pas les signaux rapides.

---

## 7. Associations et équivalences

### 7.1 Associations en série et en parallèle

En série, le courant est commun et les tensions s'ajoutent. En parallèle, la tension est commune et les courants s'ajoutent. Pour les résistances :

$$R_{\mathrm{eq}}=\sum_k R_k\quad\text{(série)},\qquad
\frac{1}{R_{\mathrm{eq}}}=\sum_k\frac{1}{R_k}\quad\text{(parallèle)}.$$

Les bobines sans couplage magnétique entre elles suivent les mêmes règles, avec $L$ à la place de $R$. Les condensateurs font l'inverse : en parallèle les charges s'ajoutent à tension commune, en série la charge est commune et les tensions s'ajoutent, donc

$$C_{\mathrm{eq}}=\sum_k C_k\quad\text{(parallèle)},\qquad
\frac{1}{C_{\mathrm{eq}}}=\sum_k\frac{1}{C_k}\quad\text{(série)}.$$

En régime sinusoïdal, les mêmes formules valent pour les impédances complexes $\underline{Z}$.

Deux formules reviennent sans cesse. Le diviseur de tension : deux impédances en série, tension aux bornes de $\underline{Z}_2$,

$$\boxed{\underline{u}_2=\underline{u}\,\frac{\underline{Z}_2}{\underline{Z}_1+\underline{Z}_2}}.$$

C'est lui qui a donné la fonction de transfert du filtre RC. Le diviseur de courant : deux branches en parallèle, courant dans la branche $\underline{Z}_1$,

$$\boxed{\underline{i}_1=\underline{i}\,\frac{\underline{Z}_2}{\underline{Z}_1+\underline{Z}_2}}.$$

Attention au croisement : le courant dans une branche est proportionnel à l'impédance de l'autre branche, car le courant préfère le chemin de moindre impédance.

### 7.2 Théorème de Thévenin

Vu de deux bornes, n'importe quel réseau linéaire se comporte comme le générateur réel de la section 4.2 : une source idéale $\mathcal E_{\mathrm{th}}$ en série avec une résistance $R_{\mathrm{th}}$. Sa caractéristique est une droite,

$$\boxed{u=\mathcal E_{\mathrm{th}}-R_{\mathrm{th}}\,i_g},$$

où $i_g$ est le courant sortant de la borne positive. Deux mesures suffisent à déterminer le modèle : $\mathcal E_{\mathrm{th}}$ est la tension à vide entre les bornes, et $R_{\mathrm{th}}$ est la résistance vue entre les bornes quand on éteint les sources indépendantes du réseau, source de tension remplacée par un fil, source de courant par un circuit ouvert.

Exemple : un diviseur formé d'une source $\mathcal E$, d'une résistance $R_1$ en série et d'une résistance $R_2$ entre les bornes de sortie. À vide, le diviseur donne $\mathcal E_{\mathrm{th}}=\mathcal E R_2/(R_1+R_2)$. Sources éteintes, $R_1$ et $R_2$ sont en parallèle vues de la sortie, donc $R_{\mathrm{th}}=R_1R_2/(R_1+R_2)$. Brancher une charge sur la sortie fait chuter la tension exactement comme avec un générateur de résistance interne $R_{\mathrm{th}}$ : c'est pour cela qu'un diviseur de tension ne peut pas alimenter une charge gourmande sans s'écrouler.

En régime sinusoïdal, le même théorème vaut avec une impédance complexe $\underline{Z}_{\mathrm{th}}$ à la place de $R_{\mathrm{th}}$.

### 7.3 Théorème de Norton

Le même réseau peut aussi être représenté par une source de courant idéale $I_N$ en parallèle avec la même résistance $R_{\mathrm{th}}$. Le courant de Norton est le courant de court-circuit entre les bornes,

$$\boxed{I_N=\frac{\mathcal E_{\mathrm{th}}}{R_{\mathrm{th}}}}.$$

Les modèles de Thévenin et de Norton sont équivalents vus de l'extérieur : même caractéristique $u(i_g)$, donc même comportement pour toute charge branchée aux bornes. On choisit celui qui simplifie le calcul, Thévenin pour une charge en série, Norton pour une charge en parallèle.

### 7.4 Adaptation d'impédance

Branchons une charge $R_L$ sur un générateur de Thévenin $\mathcal E_{\mathrm{th}}$, $R_{\mathrm{th}}$. La puissance reçue par la charge vaut

$$P=\frac{\mathcal E_{\mathrm{th}}^2 R_L}{(R_{\mathrm{th}}+R_L)^2}.$$

Elle est maximale pour

$$\boxed{R_L=R_{\mathrm{th}}},\qquad
P_{\max}=\frac{\mathcal E_{\mathrm{th}}^2}{4R_{\mathrm{th}}}.$$

C'est l'adaptation d'impédance, essentielle quand le signal disponible est faible, antenne, capteur, étage d'entrée : on veut en récupérer le maximum. Mais le rendement n'est alors que de moitié, l'autre moitié de la puissance étant dissipée dans $R_{\mathrm{th}}$. Pour distribuer de l'énergie, on fait l'inverse : $R_{\mathrm{th}}\ll R_L$, tension presque constante et rendement proche de un, au prix d'une puissance très inférieure au maximum théorique. En régime sinusoïdal, l'optimum devient $\underline{Z}_L=\underline{Z}_{\mathrm{th}}^{*}$, conjuguée de l'impédance de Thévenin.
