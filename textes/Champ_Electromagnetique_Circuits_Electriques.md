# Circuits électriques : des champs aux dipôles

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
