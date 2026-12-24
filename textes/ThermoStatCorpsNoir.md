# Quand la lumière devient un gaz

## Introduction : un spectre universel

Un four chaud, une étoile, un filament de lampe : tous émettent un rayonnement dont le spectre ne dépend, dans le cas idéal, que d'une seule grandeur, la température.

C'est le **corps noir** : un objet qui absorbe tout le rayonnement qu'il reçoit, et qui, à l'équilibre thermique, émet un spectre universel. En pratique, on le réalise par une cavité percée d'un petit trou. Le rayonnement qui en sort a oublié la nature des parois, il ne se souvient que de leur température.

Le problème, à la fin du XIXe siècle, était de calculer ce spectre. La physique classique y échouait spectaculairement. La solution a fait naître la mécanique quantique, et elle se relit aujourd'hui très simplement : le rayonnement dans la cavité est un gaz de photons, et les photons sont des bosons.

## 1. Les photons sont des bosons en nombre non conservé

Un mode du champ électromagnétique, de fréquence $\nu$, peut contenir $n=0,1,2,\ldots$ photons, chacun d'énergie $h\nu$. C'est un état quantique occupable sans limite : les photons sont des bosons.

Particularité essentielle : leur nombre n'est pas conservé. Les parois de la cavité émettent et absorbent des photons en permanence. À température et volume fixés, l'équilibre minimise l'énergie libre $F$ par rapport au nombre de photons, donc :

$$ \mu=\left(\frac{\partial F}{\partial N}\right)_{T,V}=0 $$

Le potentiel chimique du gaz de photons est nul. Ce n'est pas parce que les photons sont sans masse, c'est parce que leur nombre s'ajuste librement.

Pour un mode de fréquence $\nu$, le poids statistique d'une occupation $n$ est alors $e^{-n h\nu/k_BT}$. La somme sur $n$ est géométrique, et l'occupation moyenne vaut :

$$ \boxed{\langle n\rangle=\frac{1}{e^{h\nu/k_BT}-1}} $$

C'est la distribution de Bose-Einstein avec $\mu=0$. L'énergie thermique moyenne du mode est donc $h\nu\langle n\rangle$. On omet l'énergie de point zéro $\frac12 h\nu$ de l'oscillateur, indépendante de la température et qui ne participe pas au rayonnement échangé.

## 2. Compter les modes

Il reste à compter combien de modes existent par intervalle de fréquence. Dans une cavité de volume $V$ assez grande, les vecteurs d'onde permis forment un réseau de densité $V/(2\pi)^3$ dans l'espace des $\vec k$, pour chaque polarisation. Le nombre de modes de module $k$ inférieur à $K$, avec les deux polarisations transverses, est donc :

$$ \mathcal N(K)=2\frac{V}{(2\pi)^3}\frac{4\pi K^3}{3}=\frac{VK^3}{3\pi^2} $$

Avec $K=2\pi\nu/c$, on obtient le nombre de modes par unité de volume et par unité de fréquence :

$$ g(\nu)=\frac{8\pi\nu^2}{c^3} $$

Le facteur $\nu^2$ est purement géométrique : c'est l'aire d'une sphère dans l'espace des vecteurs d'onde.

## 3. Le spectre de Planck

L'énergie par unité de volume et par unité de fréquence s'obtient en multipliant le nombre de modes par l'énergie moyenne de chacun :

$$ \boxed{u_\nu=\frac{8\pi h\nu^3}{c^3}\,\frac{1}{e^{h\nu/k_BT}-1}} $$

C'est la loi de Planck, obtenue en 1900. Bose l'a retrouvée en 1924 par le comptage statistique des photons esquissé ci-dessus.

Deux limites éclairent la formule.

À basse fréquence, $h\nu\ll k_BT$, l'occupation moyenne vaut environ $k_BT/h\nu$, donc chaque mode porte en moyenne l'énergie $k_BT$ : c'est l'équipartition classique, et

$$ u_\nu\simeq\frac{8\pi\nu^2}{c^3}k_BT $$

C'est la loi de Rayleigh-Jeans. Prolongée à toutes les fréquences, elle donnerait une énergie totale infinie, la fameuse catastrophe ultraviolette.

À haute fréquence, $h\nu\gg k_BT$, l'occupation est écrasée par le facteur $e^{-h\nu/k_BT}$ : créer un photon coûte trop cher en énergie thermique. Le spectre retombe exponentiellement, et l'énergie totale devient finie.

On exprime aussi le spectre par unité de longueur d'onde :

$$ u_\lambda=\frac{8\pi hc}{\lambda^5}\,\frac{1}{e^{hc/(\lambda k_BT)}-1} $$

Attention, le maximum de $u_\lambda$ et celui de $u_\nu$ ne se correspondent pas par $\lambda=c/\nu$, car changer de variable déforme la densité. Pour $u_\lambda$, le maximum vérifie la loi de déplacement de Wien :

$$ \lambda_{\max}T\simeq2{,}898\times10^{-3}\ \mathrm{m\,K} $$

Plus la température augmente, plus $\lambda_{\max}$ se déplace vers les courtes longueurs d’onde. Cela ne veut pas dire que l’émission rouge diminue : à longueur d’onde fixée, elle augmente au contraire avec $T$. Mais les courtes longueurs d’onde augmentent encore plus vite, le spectre visible devient plus équilibré, et l’œil le traduit par blanc, puis blanc bleuté. Il n’y a pas de longueur d’onde du blanc : c’est la couleur perçue d’un spectre large. Et lorsque $\lambda_{\max}$ traverse le vert, le corps ne paraît pas vert, car le rouge et le bleu restent présents en quantités comparables.
![Spectre de Planck par unité de longueur d’onde pour quatre températures, dans une même échelle arbitraire. Quand $T$ augmente, le maximum se déplace vers les courtes longueurs d’onde, tandis que l’aire sous la courbe croît comme $T^4$.](../photos/FigSpectreCorpsNoir.png)

## 4. Énergie, pression et entropie du gaz de photons

Intégrons le spectre sur toutes les fréquences. Avec le changement de variable $x=h\nu/k_BT$ et l'intégrale $\int_0^\infty x^3/(e^x-1)\,dx=\pi^4/15$, la densité d'énergie totale vaut :

$$ u=aT^4,
\qquad
a=\frac{8\pi^5k_B^4}{15h^3c^3} $$

Le flux émis par une surface, ou sortant par le petit trou de la cavité, vaut $cu/4$ : l'intégration sur l'hémisphère sortant, pondérée par le cosinus de l'angle avec la normale, donne le facteur géométrique $1/4$. On obtient la loi de Stefan-Boltzmann :

$$ \boxed{F=\sigma T^4},
\qquad
\sigma=\frac{2\pi^5k_B^4}{15h^3c^2}
\simeq5{,}670\times10^{-8}\ \mathrm{W\,m^{-2}\,K^{-4}} $$

Le gaz de photons a aussi une pression. Chaque photon porte une quantité de mouvement $E/c$, et l'isotropie des directions donne, par le même genre de moyenne qu'en théorie cinétique des gaz :

$$ P=\frac{u}{3}=\frac{aT^4}{3} $$

C'est la pression de radiation, importante dans les étoiles massives et dans l'Univers primordial.

On en déduit l'entropie $S=\frac43 aVT^3$ et la capacité thermique à volume constant $C_V=4aVT^3$. Le nombre de photons, lui, croît comme $VT^3$ : chauffer la cavité crée des photons, la refroidir les fait disparaître dans les parois. L'énergie moyenne par photon vaut environ $2{,}70\,k_BT$.

Lors d'une détente adiabatique, $S$ reste constante, donc $VT^3$ aussi : le gaz de photons se refroidit en se détendant, tout en gardant un spectre de Planck. C'est ce qui est arrivé au rayonnement fossile cosmologique pendant l'expansion de l'Univers.

## 5. Et les lasers dans tout ça ?

Le corps noir servira de référence pour comprendre les lasers, par contraste.

Considérons des atomes à deux niveaux d'énergie $E_1$ et $E_2$, avec $E_2-E_1=h\nu$, en présence d'un rayonnement de densité spectrale $u_\nu$. Trois processus sont possibles, introduits par Einstein en 1917 :

- l'absorption, au taux $B_{12}u_\nu N_1$ ;
- l'émission spontanée, au taux $A_{21}N_2$ ;
- l'émission stimulée, au taux $B_{21}u_\nu N_2$, où un photon incident provoque l'émission d'un second photon dans le même mode : même fréquence, même direction, même phase.

À l'équilibre thermique, les populations suivent le facteur de Boltzmann, $N_2/N_1=e^{-h\nu/k_BT}$ pour des niveaux non dégénérés, et les taux montants et descendants se compensent :

$$ B_{12}u_\nu N_1=A_{21}N_2+B_{21}u_\nu N_2 $$

En exigeant que $u_\nu$ soit le spectre de Planck, on obtient nécessairement $B_{12}=B_{21}$ et :

$$ \frac{A_{21}}{B_{21}}=\frac{8\pi h\nu^3}{c^3} $$

Le rapport entre émission stimulée et émission spontanée, pour un atome excité, vaut alors :

$$ \frac{B_{21}u_\nu}{A_{21}}=\frac{1}{e^{h\nu/k_BT}-1}=\langle n\rangle $$

C'est exactement l'occupation moyenne du mode. Dans le visible, à température ordinaire, $h\nu/k_BT$ est de l'ordre de 80 : l'occupation thermique est ridiculement faible, et l'émission spontanée domine complètement.

Un laser fait l'inverse du corps noir. Au lieu de répartir l'énergie sur tous les modes selon Planck, il concentre un très grand nombre de photons dans un seul mode, où $\langle n\rangle\gg1$ et où l'émission stimulée domine. Cela exige une inversion de population, $N_2>N_1$, impossible à l'équilibre thermique, donc un pompage extérieur, et une cavité qui sélectionne le mode. Le corps noir est le désordre thermique maximal du champ ; le laser en est l'organisation extrême.

## À retenir

- Les photons sont des bosons de potentiel chimique nul, car leur nombre n'est pas conservé.
- Le spectre de Planck est le produit d'un comptage géométrique de modes en $\nu^2$ et de l'occupation de Bose-Einstein.
- L'énergie du gaz de photons croît en $T^4$, sa pression vaut le tiers de sa densité d'énergie.
- Le rapport émission stimulée sur émission spontanée est l'occupation moyenne du mode : c'est le pont entre corps noir et lasers.
