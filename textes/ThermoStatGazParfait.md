# Retrouver $PV=Nk_BT$ sans le postuler

## Introduction : le gaz le plus simple, et déjà presque tout

Un gaz parfait est un gaz assez dilué pour que les interactions entre particules soient négligeables, sauf lors de collisions brèves qui maintiennent l'équilibre. Chaque particule se déplace alors librement dans le volume $V$, avec une énergie cinétique $p^2/2m$.

C'est le système le plus simple de la physique statistique, et pourtant il contient déjà l'essentiel : la fonction de partition, l'indiscernabilité des particules, la distribution des vitesses, l'entropie absolue, et le critère qui décide si la statistique classique suffit ou s'il faut Bose-Einstein ou Fermi-Dirac.

Nous commençons par un gaz monoatomique, sans degrés de liberté internes. Rotation et vibration des molécules viendront ensuite.

### 1. Le problème : des lois empiriques à expliquer

Les lois des gaz ont d'abord été des lois expérimentales. À température et nombre de particules fixés, Boyle trouve $PV=\text{constante}$. À pression fixée, Charles trouve $V\propto T$. À pression et température fixées, Avogadro trouve $V\propto N$. En combinant :

$$ PV=Nk_BT $$

où $k_B=R/N_A$ relie l'échelle d'une particule à celle d'une mole.

Deux faits demandent explication. D'abord, la nature du gaz n'apparaît pas dans cette loi : ni sa masse, ni sa composition. Ensuite, l'énergie interne d'un gaz parfait ne dépend que de $T$, pas de $V$. Le comptage microscopique doit produire ces deux résultats, pas les supposer.

### 2. Une particule dans une boîte

Commençons par une seule particule libre dans le volume $V$. Nous avons déjà compté les états de translation dans la page Fermi-Dirac : dans l'espace des impulsions, chaque état orbital occupe un volume élémentaire $(2\pi\hbar)^3/V$, donc le nombre d'états dans un élément $d^3p$ est :

$$ \frac{V}{(2\pi\hbar)^3}\,d^3p=\frac{V}{h^3}\,d^3p $$

La fonction de partition d'une particule est la somme des poids de Boltzmann sur ces états, devenue une intégrale :

$$ z_1=\frac{V}{h^3}\int e^{-p^2/2mk_BT}\,d^3p $$

L'intégrale se factorise en trois intégrales gaussiennes identiques, une par composante de $\vec p$. Chacune vaut $\sqrt{2\pi mk_BT}$, donc :

$$ z_1=V\left(\frac{2\pi mk_BT}{h^2}\right)^{3/2} $$

On condense ce résultat en introduisant la **longueur d'onde thermique** :

$$ \lambda_{\mathrm{th}}=\frac{h}{\sqrt{2\pi mk_BT}},
\qquad
\boxed{z_1=\frac{V}{\lambda_{\mathrm{th}}^3}} $$

Le rapport $V/\lambda_{\mathrm{th}}^3$ se lit comme le nombre d'états de translation thermiquement accessibles à une particule. La constante de Planck $h$ apparaît dans un gaz dit classique : elle fixe la taille de la cellule élémentaire dans l'espace des phases. Nous verrons qu'elle disparaît de $PV=Nk_BT$, mais pas de l'entropie absolue.

Une éventuelle dégénérescence interne constante multiplierait $z_1$ par un facteur. Nous l'omettons ici, elle ne change ni la pression ni l'énergie.

### 3. $N$ particules indiscernables

Pour $N$ particules indépendantes, on serait tenté d'écrire $Z=z_1^N$. Mais les particules sont identiques : permuter deux particules ne crée pas un nouveau micro-état. Il faut donc diviser par le nombre de permutations :

$$ \boxed{Z=\frac{1}{N!}\left(\frac{V}{\lambda_{\mathrm{th}}^3}\right)^N} $$

Ce facteur $1/N!$ n'est pas un raffinement. Sans lui, mélanger deux compartiments contenant le même gaz produirait une entropie de mélange fictive, alors que rien n'a changé macroscopiquement : c'est le paradoxe de Gibbs. Avec lui, l'entropie est extensive, comme elle doit l'être.

Avec la formule de Stirling, $\ln N!\simeq N\ln N-N$, on obtient :

$$ \ln Z=N\left[\ln\left(\frac{V}{N\lambda_{\mathrm{th}}^3}\right)+1\right] $$

puis l'énergie libre $F=-k_BT\ln Z$ :

$$ F=-Nk_BT\left[\ln\left(\frac{V}{N\lambda_{\mathrm{th}}^3}\right)+1\right] $$

Tout le reste suit par dérivation.

La pression est $P=-(\partial F/\partial V)_{T,N}$. Seul le logarithme dépend de $V$, et sa dérivée donne $N/V$ :

$$ \boxed{PV=Nk_BT} $$

La loi des gaz parfaits est retrouvée, et l'on comprend pourquoi la masse n'y figure pas : elle est contenue dans $\lambda_{\mathrm{th}}$, qui ne dépend pas de $V$. Des particules plus lourdes vont plus lentement, mais elles transfèrent davantage d'impulsion lors des chocs ; les deux effets se compensent exactement.

Le potentiel chimique est $\mu=(\partial F/\partial N)_{T,V}$ :

$$ \mu=k_BT\ln\left(n\lambda_{\mathrm{th}}^3\right),
\qquad n=\frac{N}{V} $$

Il est négatif dans le régime classique, où $n\lambda_{\mathrm{th}}^3\ll1$. Ajouter une particule à un gaz dilué fait baisser l'énergie libre, parce qu'elle dispose d'un grand nombre d'états libres.

L'énergie interne vient de $U=-\partial\ln Z/\partial\beta$. Comme $\lambda_{\mathrm{th}}\propto\beta^{1/2}$, le terme en $\beta$ dans $\ln Z$ est $-\frac32N\ln\beta$, d'où :

$$ \boxed{U=\frac32Nk_BT} $$

Elle ne dépend que de $T$, comme l'expérience l'indiquait. Chaque composante de l'impulsion contribue pour $\frac12k_BT$ : c'est l'équipartition, sur laquelle nous reviendrons.

Enfin, $S=(U-F)/T$ donne l'entropie absolue du gaz monoatomique :

$$ \boxed{S=Nk_B\left[\ln\left(\frac{V}{N\lambda_{\mathrm{th}}^3}\right)+\frac52\right]} $$

C'est la formule de Sackur-Tetrode, obtenue indépendamment par Otto Sackur et Hugo Tetrode en 1912. Elle ne donne pas seulement des variations d'entropie, mais l'entropie elle-même, parce que $h$ fixe l'origine du comptage. Pour l'argon à $300\,\mathrm{K}$ sous une atmosphère, elle donne environ $154{,}9\,\mathrm{J\,mol^{-1}\,K^{-1}}$, en accord avec les tables thermodynamiques.

### 4. La distribution de Maxwell des vitesses

La fonction de partition donne les grandeurs moyennes, mais pas la répartition des vitesses. Elle se lit directement dans le poids de Boltzmann. La probabilité d'une composante de vitesse est gaussienne :

$$ p(v_x)=\sqrt{\frac{m}{2\pi k_BT}}\,
e^{-mv_x^2/2k_BT} $$

Les trois composantes sont indépendantes et jouent des rôles symétriques. Pour passer au module $v$ de la vitesse, il faut compter les vecteurs vitesse de module compris entre $v$ et $v+dv$ : ils occupent une coquille sphérique de volume $4\pi v^2dv$ dans l'espace des vitesses. D'où la distribution de Maxwell :

$$ \boxed{f(v)=4\pi\left(\frac{m}{2\pi k_BT}\right)^{3/2}
v^2e^{-mv^2/2k_BT}} $$

Sa forme se comprend sans calcul. Le facteur $v^2$ annule la distribution en $v=0$ : il y a très peu de vecteurs vitesse de petit module. L'exponentielle écrase les grandes vitesses, trop coûteuses en énergie. Entre les deux, un maximum.

![Distribution de Maxwell des vitesses](../photos/FigGazParfait_MaxwellDistrib.png)
*Distribution des vitesses dans l'azote à trois températures. Chauffer déplace le maximum vers les grandes vitesses et élargit la distribution, à aire totale constante.*

Trois vitesses caractéristiques résument la distribution :

$$ v_{\mathrm{mp}}=\sqrt{\frac{2k_BT}{m}},
\qquad
\langle v\rangle=\sqrt{\frac{8k_BT}{\pi m}},
\qquad
\sqrt{\langle v^2\rangle}=\sqrt{\frac{3k_BT}{m}} $$

vitesse la plus probable, vitesse moyenne et vitesse quadratique moyenne. Pour l'azote à $300\,\mathrm{K}$, elles valent environ $422$, $476$ et $517\,\mathrm{m\,s^{-1}}$. Les molécules de l'air se déplacent donc à des vitesses comparables à celle du son, ce qui n'a rien d'un hasard : le son est précisément une perturbation qui se propage de molécule en molécule.

Le contrôle de cohérence est immédiat : $\frac12m\langle v^2\rangle=\frac32k_BT$, et l'on retrouve $U=\frac32Nk_BT$.

### 5. Équipartition, rotation, vibration

L'équipartition dit que chaque terme quadratique de l'énergie, comme $p_x^2/2m$, contribue pour $\frac12k_BT$ à l'énergie moyenne et $\frac12k_B$ à la capacité thermique. Mais elle n'est valable que si $k_BT$ est grand devant l'écart entre niveaux quantiques du degré de liberté considéré. C'est là que les molécules réelles racontent une histoire plus riche.

Une molécule diatomique possède, en plus de la translation, deux rotations utiles, autour des axes perpendiculaires à la liaison, et une vibration le long de la liaison. La vibration compte double dans l'équipartition, énergie cinétique et énergie potentielle.

Or les échelles de température sont très différentes. Pour $N_2$, la température caractéristique de rotation vaut environ $3\,\mathrm{K}$, celle de vibration environ $3400\,\mathrm{K}$. À température ambiante, la rotation est donc pleinement active, la vibration est gelée : $k_BT$ est trop petit pour exciter le premier niveau vibrationnel.

Les capacités thermiques suivent :

| Modèle                                       | $C_V/Nk_B$ | $C_P/Nk_B$ | $\gamma=C_P/C_V$ |
| -------------------------------------------- | ----------:| ----------:| ----------------:|
| Monoatomique                                 | $3/2$      | $5/2$      | $1{,}67$         |
| Diatomique, rotation active, vibration gelée | $5/2$      | $7/2$      | $1{,}40$         |
| Diatomique, vibration aussi active           | $7/2$      | $9/2$      | $1{,}29$         |

avec $C_P-C_V=Nk_B$, puisque $H=U+PV$ et $PV=Nk_BT$. Le $\gamma\simeq1{,}40$ de l'air à température ambiante est ainsi une signature directe de la structure diatomique de $N_2$ et $O_2$, et du gel de leur vibration.

À haute température, la vibration s'active progressivement et $C_V$ augmente, avant que la dissociation puis l'ionisation ne détruisent le modèle. À basse température, c'est la rotation qui gèle, effet spectaculaire dans l'hydrogène, dont la température de rotation vaut environ $88\,\mathrm{K}$.

L'équipartition n'est donc pas une loi universelle : c'est la limite classique, degré de liberté par degré de liberté, quand la température dépasse l'écart quantique correspondant.

### 6. Quand le classique cesse

Il reste à dire quand tout ce chapitre est valable. Les distributions de Bose-Einstein et de Fermi-Dirac se réduisent à celle de Boltzmann lorsque les occupations moyennes sont très inférieures à $1$, c'est-à-dire lorsque la fugacité $e^{\mu/k_BT}$ est très petite. Or nous avons trouvé $\mu=k_BT\ln(n\lambda_{\mathrm{th}}^3)$, donc la condition s'écrit :

$$ \boxed{n\lambda_{\mathrm{th}}^3\ll1} $$

Elle se lit aussi géométriquement : $\lambda_{\mathrm{th}}$ doit être très inférieure à la distance moyenne entre particules, $n^{-1/3}$. Les paquets d'onde ne se recouvrent pas, les particules se disputent rarement le même état, et l'identité quantique ne joue aucun rôle.

Les ordres de grandeur sont éloquents. Pour l'azote de l'air à $300\,\mathrm{K}$, $\lambda_{\mathrm{th}}\simeq1{,}9\times10^{-11}\,\mathrm{m}$, la distance entre molécules vaut environ $3{,}4\times10^{-9}\,\mathrm{m}$, et $n\lambda_{\mathrm{th}}^3\simeq1{,}7\times10^{-7}$ : le classique est excellent.

Pour les électrons du cuivre à la même température, $\lambda_{\mathrm{th}}\simeq4{,}3\times10^{-9}\,\mathrm{m}$, mais la distance entre électrons n'est que d'environ $2{,}3\times10^{-10}\,\mathrm{m}$, et $n\lambda_{\mathrm{th}}^3$ vaut plusieurs milliers. Les paquets d'onde se recouvrent massivement, l'exclusion de Pauli domine, et il faut la mer de Fermi.

Entre les deux, un gaz de bosons assez froid et dense atteint $n\lambda_{\mathrm{th}}^3\sim1$ et condense : c'est la condensation de Bose-Einstein. Le gaz parfait classique est donc le régime commun, dilué et chaud, dont les gaz quantiques sont les deux sorties possibles.

Le modèle a une seconde limite, indépendante : les interactions. Un gaz réel dense, ou proche de la liquéfaction, s'écarte de $PV=Nk_BT$ même si la statistique classique reste valable. Ce sera l'affaire des gaz réels.

### À retenir

- La fonction de partition d'une particule vaut $z_1=V/\lambda_{\mathrm{th}}^3$, où $\lambda_{\mathrm{th}}$ est la longueur d'onde thermique.
- Le facteur $1/N!$ traduit l'indiscernabilité et rend l'entropie extensive.
- $F=-k_BT\ln Z$ donne $PV=Nk_BT$, $U=\frac32Nk_BT$, $\mu=k_BT\ln(n\lambda_{\mathrm{th}}^3)$ et l'entropie de Sackur-Tetrode.
- Les vitesses suivent la distribution de Maxwell, produit d'un facteur géométrique $v^2$ et du poids de Boltzmann.
- L'équipartition ne vaut que pour les degrés de liberté dont l'écart quantique est petit devant $k_BT$ : rotation active, vibration gelée dans l'air à température ambiante.
- Le régime classique est défini par $n\lambda_{\mathrm{th}}^3\ll1$. Au-delà commencent les gaz quantiques.
