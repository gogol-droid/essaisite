# Équilibre mécanique (en pression)

Considérons deux gaz parfaits contenant respectivement $n_1$ et $n_2$ moles. Leurs capacités calorifiques molaires à volume constant, supposées constantes, sont $C_1$ et $C_2$. Ils sont initialement aux températures $T_{1,0}$ et $T_{2,0}$ et aux pressions $P_{1,0}$ et $P_{2,0}$. Ils occupent deux compartiments adiabatiques de volumes $V_{1,0}$ et $V_{2,0}$, séparés par un piston lui aussi supposé adiabatique.

Le cas d'un piston mobile parfaitement adiabatique met en évidence une indétermination du modèle, qui peut sembler paradoxale.

## Ce que l'on sait vraiment

Pour un gaz parfait dont la capacité calorifique molaire à volume constant est constante :
$$U_1 = n_1 C_1 T_1, \qquad U_2 = n_2 C_2 T_2$$

L'ensemble est adiabatique et son volume total est constant. Il n'échange donc ni chaleur ni travail avec l'extérieur :
$$U_1 + U_2 = U_{1,0} + U_{2,0} = U = \text{constante}$$

La conservation de l'énergie s'écrit alors :
$$n_1 C_1 T_{1,\mathrm{eq}} + n_2 C_2 T_{2,\mathrm{eq}} = n_1 C_1 T_{1,0} + n_2 C_2 T_{2,0} \tag{1}$$
À l'équilibre mécanique, la pression est commune, notons-la $P$ :
$$P V_{1,\mathrm{eq}} = n_1 R T_{1,\mathrm{eq}}, \qquad P V_{2,\mathrm{eq}} = n_2 R T_{2,\mathrm{eq}} \tag{2}$$
et
$$V_{1,\mathrm{eq}} + V_{2,\mathrm{eq}} = V_{1,0} + V_{2,0} = V_{\mathrm{tot}} \tag{3}$$
Les volumes initiaux sont donnés par :
$$V_{1,0} = \frac{n_1 R T_{1,0}}{P_{1,0}}, \qquad V_{2,0} = \frac{n_2 R T_{2,0}}{P_{2,0}}$$

Nous avons cinq inconnues, $P$, $T_{1,\mathrm{eq}}$, $T_{2,\mathrm{eq}}$, $V_{1,\mathrm{eq}}$ et $V_{2,\mathrm{eq}}$, pour quatre équations : (1), les deux relations (2) et (3). Il reste donc un degré de liberté.

**Dans ce modèle, l'équilibre mécanique ne suffit pas à imposer l'équilibre thermique entre les deux compartiments.**

On peut le voir explicitement. Prenons $T_{1,\mathrm{eq}}$ comme paramètre libre. L'équation (1) donne :
$$T_{2,\mathrm{eq}} = \frac{U - n_1 C_1 T_{1,\mathrm{eq}}}{n_2 C_2}$$

Les équations (2) et (3) donnent :
$$V_{\mathrm{tot}} = \frac{R}{P}\left(n_1 T_{1,\mathrm{eq}} + n_2 T_{2,\mathrm{eq}}\right)$$

soit :
$$P = \frac{R}{V_{\mathrm{tot}}}\left[n_1 T_{1,\mathrm{eq}} + \frac{U - n_1 C_1 T_{1,\mathrm{eq}}}{C_2}\right]$$

L'expression de la pression est affine en $T_{1,\mathrm{eq}}$. Sans hypothèse supplémentaire sur l'évolution du piston, ces seules conditions ne déterminent pas $T_{1,\mathrm{eq}}$.

Le travail transmis du compartiment 1 au compartiment 2 vérifie :
$$W_{1\to 2} = -\Delta U_1 = \Delta U_2$$

Le piston parfaitement adiabatique est une idéalisation qui permet d'étudier les échanges mécaniques sans échange thermique direct. Elle admet une famille d'états d'équilibre mécanique, caractérisés par une pression commune mais des températures éventuellement différentes.

Un piston réel possède une masse finie et subit des fluctuations microscopiques. Son mouvement peut transmettre de l'énergie entre les deux compartiments. À très long terme, ce couplage peut conduire à l'équilibre thermique complet, où les températures deviennent communes. L'indétermination n'est donc pas une contradiction de la thermodynamique, mais une conséquence des hypothèses restrictives du modèle.

### Trajectoires adiabatiques réversibles : modèle de référence

On peut construire un état de référence en supposant que chaque gaz suit séparément une transformation adiabatique réversible jusqu'à une pression finale commune. Cette construction n'est pas le mouvement spontané d'un piston isolé : si les pressions initiales diffèrent, le piston accélère et l'évolution réelle n'est pas quasi statique. Les relations qui suivent ne garantissent donc pas, à elles seules, la conservation de l'énergie totale des deux gaz.

Pour un gaz parfait dont la capacité calorifique molaire $C_V$ est constante :
$$dS=nC_V\frac{dT}{T}+nR\frac{dV}{V}$$

Donc, pour une transformation isentropique :
$$C_V\,d\ln T+R\,d\ln V=0$$

En intégrant :
$$\ln T+\frac{R}{C_V}\ln V=\text{constante}$$

Avec $\gamma=1+\frac{R}{C_V}$, on obtient :
$$TV^{\gamma-1}=\text{constante}$$

Puis, en utilisant \(PV=nRT\) :
$$PV^\gamma=\text{constante}$$

Pour les deux compartiments :
$$P V_1^{\gamma_1} = P_{1,0} V_{1,0}^{\gamma_1}, \qquad P V_2^{\gamma_2} = P_{2,0} V_{2,0}^{\gamma_2}$$

avec $\gamma_i = 1 + R/C_i$. On a alors :
$$V_{1,\mathrm{eq}} = V_{1,0}\left(\frac{P_{1,0}}{P}\right)^{1/\gamma_1}, \qquad V_{2,\mathrm{eq}} = V_{2,0}\left(\frac{P_{2,0}}{P}\right)^{1/\gamma_2}$$

L'équation (3) donne l'équation implicite suivante pour $P$, à résoudre numériquement en général :
$$V_{1,0}\left(\frac{P_{1,0}}{P}\right)^{1/\gamma_1} + V_{2,0}\left(\frac{P_{2,0}}{P}\right)^{1/\gamma_2} = V_{1,0} + V_{2,0}$$

Cette construction isentropique fournit un état de référence, mais ne détermine pas l'état final réel du système isolé.

### Cas particulier agréable : même $\gamma$

Si les deux gaz ont le même $\gamma$, il y a une forme explicite. Posons :
$$\alpha = \frac{V_{2,0}}{V_{1,0}}\left(\frac{P_{2,0}}{P_{1,0}}\right)^{1/\gamma}$$
Alors :
$$V_{1,\mathrm{eq}} = \frac{V_{\mathrm{tot}}}{1+\alpha}, \qquad V_{2,\mathrm{eq}} = \frac{\alpha V_{\mathrm{tot}}}{1+\alpha}$$
et
$$P = P_{1,0}\left(\frac{V_{1,0}}{V_{1,\mathrm{eq}}}\right)^{\gamma} = P_{2,0}\left(\frac{V_{2,0}}{V_{2,\mathrm{eq}}}\right)^{\gamma}$$
Les températures finales s'en déduisent par (2) :
$$T_{1,\mathrm{eq}} = \frac{P V_{1,\mathrm{eq}}}{n_1 R}, \qquad T_{2,\mathrm{eq}} = \frac{P V_{2,\mathrm{eq}}}{n_2 R}$$

Elles sont en général différentes. Cette construction ne doit pas être confondue avec l'équilibre complet du système isolé, qui doit aussi respecter la conservation de l'énergie totale.

Un piston réel, même très isolant, n'est pas parfaitement immobile à l'équilibre mécanique. Les molécules le heurtent des deux côtés et ses fluctuations peuvent transmettre de l'énergie d'un compartiment à l'autre, même si la conduction thermique dans le matériau est négligeable.
Autrement dit :

- à court terme : équilibre mécanique, $P_1 = P_2$, mais $T_1 \neq T_2$ ;
- à long terme : les fluctuations du piston peuvent thermaliser les deux gaz.

C'est le **paradoxe du piston adiabatique** : l'état « pressions égales, températures différentes » est un équilibre mécanique, mais pas l'équilibre thermodynamique complet. L'équilibre complet, qui maximise l'entropie totale sous les contraintes imposées, exige aussi $T_1 = T_2$.

### Température finale commune

Si l'on admet $T_{1,\mathrm{eq}} = T_{2,\mathrm{eq}} = T_{\mathrm{eq}}$, la conservation de l'énergie totale suffit à déterminer $T_{\mathrm{eq}}$.
Au départ :
$$U = U_{1,0} + U_{2,0} = n_1 C_1 T_{1,0} + n_2 C_2 T_{2,0}$$

À l'arrivée, avec $C_1, C_2$ supposés constants :
$$U = n_1 C_1 T_{\mathrm{eq}} + n_2 C_2 T_{\mathrm{eq}} = (n_1 C_1 + n_2 C_2) T_{\mathrm{eq}}$$

Donc :
$$T_{\mathrm{eq}} = \frac{n_1 C_1 T_{1,0} + n_2 C_2 T_{2,0}}{n_1 C_1 + n_2 C_2}$$

C'est une moyenne pondérée par les capacités calorifiques totales $n_i C_i$, pas par les nombres de moles. Si $C_1 \neq C_2$, le gaz qui a la plus grande capacité thermique « tire » davantage $T_{\mathrm{eq}}$ vers sa température initiale.

### Pression finale

Le volume total est constant :
$$V_{\mathrm{tot}} = V_{1,0} + V_{2,0} = R\left(\frac{n_1 T_{1,0}}{P_{1,0}} + \frac{n_2 T_{2,0}}{P_{2,0}}\right)$$

À l'équilibre final, les deux gaz sont à $P$ et $T_{\mathrm{eq}}$ :
$$P V_{\mathrm{tot}} = (n_1 + n_2) R T_{\mathrm{eq}}$$

soit :
$$P = \frac{(n_1+n_2) R}{V_{\mathrm{tot}}} T_{\mathrm{eq}}$$

En remplaçant $T_{\mathrm{eq}}$ et $V_{\mathrm{tot}}$ :
$$P = \frac{(n_1+n_2)\dfrac{n_1 C_1 T_{1,0} + n_2 C_2 T_{2,0}}{n_1 C_1 + n_2 C_2}}{\dfrac{n_1 T_{1,0}}{P_{1,0}} + \dfrac{n_2 T_{2,0}}{P_{2,0}}}$$

C'est maintenant complètement déterminé par les données initiales, sans hypothèse sur $\gamma$ ni sur la façon dont le piston a bougé.

On peut aussi écrire les volumes finaux :
$$V_{1,\mathrm{eq}} = \frac{n_1}{n_1+n_2} V_{\mathrm{tot}}, \qquad V_{2,\mathrm{eq}} = \frac{n_2}{n_1+n_2} V_{\mathrm{tot}}$$

À $P$ et $T$ communes, les volumes se partagent proportionnellement aux nombres de moles.

Le piston ne conduit pas de chaleur, mais ses fluctuations peuvent transmettre de l'énergie entre les gaz sous forme de travail mécanique. Le système global reste adiabatique, tandis que l'énergie de chaque compartiment varie. Ce couplage dynamique permet d'atteindre un état final unique parmi la famille d'états mécaniquement équilibrés.

En pratique :

- **Équilibrage mécanique** : rapide, le piston se déplace jusqu'à $P_1 = P_2$.
- **Équilibrage thermique** : plus lent, les fluctuations du piston transfèrent de l'énergie jusqu'à ce que $T_1 = T_2$.

pour une simulation d'équilibre entre deux gaz séparés par un piston, voir: progjava/gazpiston.html
