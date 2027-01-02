# **1. L'équation de Schrödinger**

## **1.1. Équation dépendante du temps**

L'évolution temporelle d'un système quantique isolé est décrite par l'équation :

$$\boxed{ i\hbar\frac{d}{dt}|\psi(t)\rangle =\hat H(t)|\psi(t)\rangle }$$

où :

- $|\psi(t)\rangle$ est le vecteur d'état du système ;

- $\hbar$ est la constante de Planck réduite ;

- $\hat H(t)$ est l'opérateur Hamiltonien.

L'Hamiltonien représente l'énergie totale du système. Il contient les contributions cinétiques et potentielles, ainsi que les éventuelles interactions avec des champs extérieurs.

Cette équation est un postulat fondamental de la mécanique quantique non relativiste.

Elle est linéaire : si deux états $|\psi_1(t)\rangle$ et $|\psi_2(t)\rangle$ sont solutions, toute combinaison linéaire à coefficients constants est également une solution.

C'est une propriété essentielle, qui permet notamment l'évolution cohérente des superpositions quantiques.

## **1.2. Équation dans la représentation en position**

Pour une particule non relativiste de masse $m$, soumise à un potentiel $V(\mathbf r,t)$, l'Hamiltonien s'écrit :

$$\hat H=\frac{\hat{\mathbf p}^{\,2}}{2m}+V(\mathbf r,t)$$

En utilisant la représentation en position :

$$\hat{\mathbf p}=-i\hbar\nabla$$

on obtient :

$$\boxed{ i\hbar\frac{\partial\psi}{\partial t} = -\frac{\hbar^2}{2m}\nabla^2\psi +V(\mathbf r,t)\psi }$$

Cette équation est l'équation de Schrödinger dans sa forme usuelle.

Elle est du premier ordre en temps et du second ordre en espace.

Il est important de remarquer que la fonction d'onde est généralement complexe. Son évolution ne décrit donc pas simplement la propagation d'une densité de probabilité, mais celle d'une amplitude de probabilité dont la phase joue un rôle essentiel.

## **1.3. Conservation de la probabilité**

Une propriété fondamentale de l'équation de Schrödinger est la conservation de la norme de l'état.

Partons de :

$$i\hbar\frac{d}{dt}|\psi\rangle =\hat H|\psi\rangle$$

En prenant l'adjoint :

$$-i\hbar\frac{d}{dt}\langle\psi| =\langle\psi|\hat H$$

où l'on suppose l'Hamiltonien auto-adjoint.

Calculons la dérivée du produit scalaire :

$$\frac{d}{dt}\langle\psi|\psi\rangle = \frac{d\langle\psi|}{dt}|\psi\rangle +\langle\psi|\frac{d|\psi\rangle}{dt}$$

En remplaçant les dérivées :

$$\frac{d}{dt}\langle\psi|\psi\rangle = \frac{i}{\hbar}\langle\psi|\hat H|\psi\rangle -\frac{i}{\hbar}\langle\psi|\hat H|\psi\rangle =0$$

On obtient donc :

$$\boxed{ \langle\psi(t)|\psi(t)\rangle =\text{constante} }$$

La normalisation de l'état est ainsi conservée au cours du temps.

Cette propriété est indispensable à l'interprétation probabiliste de la fonction d'onde : la probabilité totale de trouver la particule doit rester égale à un.

Dans la représentation en position, cette conservation conduit à l'équation de continuité :

$$\frac{\partial |\psi|^2}{\partial t} +\nabla\cdot\mathbf j=0$$

avec le courant de probabilité :

$$\boxed{ \mathbf j= \frac{\hbar}{2mi} \left(\psi^*\nabla\psi-\psi\nabla\psi^*\right) }$$

Cette équation traduit une conservation locale de la probabilité, analogue à une équation de conservation de la masse ou de la charge en physique classique.

## **2. L'opérateur d'évolution temporelle**

### **2.1. Définition**

L'équation de Schrödinger permet de déterminer l'évolution d'un état à partir de sa valeur initiale.

On peut donc introduire un opérateur d'évolution temporelle $\hat U(t,t_0)$, tel que :

$$\boxed{ |\psi(t)\rangle =\hat U(t,t_0)|\psi(t_0)\rangle }$$

Cet opérateur doit satisfaire :

$$i\hbar\frac{\partial \hat U}{\partial t} =\hat H(t)\hat U$$

avec la condition initiale :

$$\hat U(t_0,t_0)=\hat I$$

où $\hat I$ est l'opérateur identité.

Il contient toute l'information sur l'évolution temporelle du système entre les instants $t_0$ et $t$.

### **2.2. Unitarité de l'évolution**

La conservation de la norme impose que :

$$\langle\psi(t)|\psi(t)\rangle = \langle\psi(t_0)|\psi(t_0)\rangle$$

Cette propriété doit être vérifiée pour tout état initial.

Il en résulte :

$$\boxed{ \hat U^\dagger\hat U =\hat U\hat U^\dagger =\hat I }$$

L'opérateur d'évolution est donc unitaire.

L'unitarité garantit la conservation des produits scalaires :

$$\langle\phi(t)|\psi(t)\rangle = \langle\phi(t_0)|\psi(t_0)\rangle$$

Les probabilités de transition entre deux états évoluant librement de la même manière sont ainsi conservées.

L'évolution quantique d'un système isolé est donc une transformation unitaire de son espace de Hilbert.

### **2.3. Hamiltonien indépendant du temps**

Lorsque l'Hamiltonien ne dépend pas explicitement du temps, l'équation d'évolution devient particulièrement simple.

On peut montrer que :

$$\boxed{ \hat U(t,t_0) = \exp\left[-\frac{i}{\hbar}\hat H(t-t_0)\right] }$$

L'exponentielle d'un opérateur est définie par son développement en série :

$$e^{\hat A} = \hat I+\hat A+\frac{\hat A^2}{2!} +\frac{\hat A^3}{3!}+\cdots$$

L'opérateur d'évolution est donc entièrement déterminé par l'Hamiltonien.

Cette expression est l'une des relations les plus importantes de la dynamique quantique.

Elle montre que l'Hamiltonien joue le rôle de générateur des translations temporelles, de la même manière que l'opérateur quantité de mouvement est associé aux translations spatiales.

## **3. États stationnaires et spectre d'énergie**

### **3.1. Recherche des états propres de l'Hamiltonien**

Considérons un Hamiltonien indépendant du temps.

On recherche les états propres de cet opérateur :

$$\boxed{ \hat H|\phi_n\rangle =E_n|\phi_n\rangle }$$

Les $E_n$ sont les valeurs propres de l'énergie.

En appliquant l'opérateur d'évolution à un tel état :

$$|\psi_n(t)\rangle = e^{-\frac{i}{\hbar}\hat Ht}|\phi_n\rangle$$

et en utilisant l'équation aux valeurs propres :

$$\boxed{ |\psi_n(t)\rangle = e^{-iE_nt/\hbar}|\phi_n\rangle }$$

L'état propre de l'énergie ne change donc que par un facteur de phase complexe.

Dans la représentation en position :

$$\psi_n(\mathbf r,t) = \phi_n(\mathbf r)e^{-iE_nt/\hbar}$$

On obtient immédiatement :

$$|\psi_n(\mathbf r,t)|^2 = |\phi_n(\mathbf r)|^2$$

La densité de probabilité est indépendante du temps.

C'est pour cette raison que l'on parle d'état stationnaire.

Il faut toutefois noter que l'état quantique lui-même évolue : sa phase dépend du temps. C'est uniquement la distribution des probabilités associées à cet état qui reste constante.

### **3.2. Décomposition sur les états propres**

Supposons que les états propres de l'Hamiltonien forment une base orthonormée.

Un état initial quelconque peut alors s'écrire :

$$|\psi(0)\rangle = \sum_n c_n|\phi_n\rangle$$

avec :

$$c_n=\langle\phi_n|\psi(0)\rangle$$

L'évolution temporelle donne :

$$|\psi(t)\rangle = e^{-\frac{i}{\hbar}\hat Ht} \sum_n c_n|\phi_n\rangle$$

D'où :

$$\boxed{ |\psi(t)\rangle = \sum_n c_n e^{-iE_nt/\hbar}|\phi_n\rangle }$$

Les amplitudes associées aux différents états propres conservent leur module, mais acquièrent des phases différentes.

La probabilité d'obtenir une énergie $E_n$, lors d'une mesure de l'énergie, reste donc égale à :

$$P(E_n)=|c_n|^2$$

En revanche, les phases relatives entre les composantes évoluent. Elles peuvent modifier les probabilités associées à d'autres observables.

C'est à l'origine de nombreux phénomènes d'oscillation et d'interférence quantiques.

### **3.3. Exemple : superposition de deux états d'énergie**

Considérons un système préparé dans l'état :

$$|\psi(0)\rangle = \frac{1}{\sqrt 2} \left(|\phi_1\rangle+|\phi_2\rangle\right)$$

où les deux états sont propres de l'Hamiltonien :

$$\hat H|\phi_1\rangle=E_1|\phi_1\rangle$$

$$\hat H|\phi_2\rangle=E_2|\phi_2\rangle$$

L'état évolue selon :

$$|\psi(t)\rangle = \frac{1}{\sqrt 2} \left( e^{-iE_1t/\hbar}|\phi_1\rangle + e^{-iE_2t/\hbar}|\phi_2\rangle \right)$$

On peut factoriser la première phase :

$$|\psi(t)\rangle = \frac{e^{-iE_1t/\hbar}}{\sqrt 2} \left( |\phi_1\rangle+ e^{-i(E_2-E_1)t/\hbar}|\phi_2\rangle \right)$$

La phase globale devant la parenthèse n'a aucune conséquence physique.

En revanche, la phase relative évolue à la pulsation :

$$\boxed{ \omega=\frac{E_2-E_1}{\hbar} }$$

Cette pulsation caractérise l'évolution de la superposition.

On retrouve ici une relation fondamentale entre différence d'énergie et fréquence, que l'on rencontrera notamment dans les phénomènes d'absorption et d'émission de photons.

## **4. Évolution des valeurs moyennes : théorème d'Ehrenfest**

L'évolution d'un état quantique entraîne celle des valeurs moyennes des observables.

Pour une observable représentée par un opérateur $\hat A$, sa valeur moyenne est :

$$\langle A\rangle = \langle\psi|\hat A|\psi\rangle$$

Nous pouvons chercher comment cette quantité évolue dans le temps.

En dérivant :

$$\frac{d\langle A\rangle}{dt} = \frac{d\langle\psi|}{dt}\hat A|\psi\rangle + \langle\psi|\frac{\partial\hat A}{\partial t}|\psi\rangle + \langle\psi|\hat A\frac{d|\psi\rangle}{dt}$$

En utilisant l'équation de Schrödinger et son adjointe, on obtient :

$$\boxed{ \frac{d\langle A\rangle}{dt} = \frac{i}{\hbar}\langle[\hat H,\hat A]\rangle + \left\langle\frac{\partial\hat A}{\partial t}\right\rangle }$$

où :

$$[\hat H,\hat A] = \hat H\hat A-\hat A\hat H$$

est le commutateur de l'Hamiltonien et de l'observable.

Cette relation est appelée équation d'évolution des valeurs moyennes.

Elle montre que l'évolution d'une grandeur physique dépend de sa compatibilité avec l'Hamiltonien, c'est-à-dire de leur commutateur.

## **4.1. Application à la position et à la quantité de mouvement**

Considérons une particule soumise à un potentiel $V(\mathbf r)$, avec :

$$\hat H=\frac{\hat{\mathbf p}^{\,2}}{2m}+V(\hat{\mathbf r})$$

Pour la position, on utilise la relation :

$$[\hat x,\hat p_x]=i\hbar$$

On trouve :

$$[\hat H,\hat x] = -\frac{i\hbar}{m}\hat p_x$$

D'où :

$$\boxed{ \frac{d\langle x\rangle}{dt} = \frac{\langle p_x\rangle}{m} }$$

Pour la quantité de mouvement :

$$[\hat H,\hat p_x] = i\hbar\frac{\partial V}{\partial x}$$

et donc :

$$\boxed{ \frac{d\langle p_x\rangle}{dt} = -\left\langle\frac{\partial V}{\partial x}\right\rangle }$$

En regroupant ces deux relations :

$$\boxed{ m\frac{d^2\langle x\rangle}{dt^2} = -\left\langle\frac{\partial V}{\partial x}\right\rangle }$$

On retrouve une relation très proche de la deuxième loi de Newton.

C'est le théorème d'Ehrenfest.

Il établit un lien remarquable entre mécanique quantique et mécanique classique : les valeurs moyennes de la position et de la quantité de mouvement suivent des équations qui ressemblent aux équations classiques du mouvement.

Il faut cependant être prudent : en général,

$$\left\langle\frac{\partial V}{\partial x}\right\rangle \neq \frac{\partial V(\langle x\rangle)}{\partial x}$$

Les valeurs moyennes ne suivent donc pas nécessairement exactement une trajectoire classique.

Cette correspondance devient particulièrement intéressante lorsque les distributions de position sont suffisamment localisées ou lorsque le potentiel varie peu à l'échelle de leur extension spatiale.

## **5. Les représentations de Schrödinger et de Heisenberg**

Jusqu'ici, nous avons considéré que l'évolution temporelle était portée par le vecteur d'état, tandis que les opérateurs associés aux observables restaient fixes, sauf dépendance explicite en temps.

C'est ce que l'on appelle la représentation de Schrödinger.

Il existe une autre manière de décrire la même évolution : la représentation de Heisenberg.

### **5.1. Représentation de Schrödinger**

Dans cette représentation :

- Les états évoluent au cours du temps.

- Les opérateurs associés aux observables ne dépendent pas du temps, sauf dépendance explicite.

On écrit :

$$|\psi_S(t)\rangle = \hat U(t,t_0)|\psi_S(t_0)\rangle$$

La valeur moyenne d'une observable est :

$$\langle A\rangle = \langle\psi_S(t)|\hat A_S|\psi_S(t)\rangle$$

### **5.2. Représentation de Heisenberg**

Dans cette représentation, on choisit au contraire de conserver l'état constant :

$$|\psi_H\rangle=|\psi_S(t_0)\rangle$$

L'évolution temporelle est alors transférée aux opérateurs :

$$\boxed{ \hat A_H(t) = \hat U^\dagger(t,t_0) \hat A_S \hat U(t,t_0) }$$

La valeur moyenne devient :

$$\langle A\rangle = \langle\psi_H|\hat A_H(t)|\psi_H\rangle$$

Les deux représentations donnent évidemment les mêmes résultats physiques.

### **5.3. Équation de Heisenberg**

En dérivant l'opérateur précédent, on obtient :

$$\boxed{ \frac{d\hat A_H}{dt} = \frac{i}{\hbar}[\hat H_H,\hat A_H] + \left(\frac{\partial\hat A}{\partial t}\right)_H }$$

Cette équation ressemble fortement à l'équation d'évolution des valeurs moyennes.

La différence est importante : ici, il s'agit d'une équation portant directement sur les opérateurs, et non sur leurs valeurs moyennes.

La représentation de Heisenberg est particulièrement utile pour étudier les systèmes dont les observables évoluent de manière simple, notamment l'oscillateur harmonique et les champs quantiques.

Elle met également en évidence le rôle de l'Hamiltonien comme générateur de l'évolution temporelle.

## **6. Hamiltoniens dépendant du temps**

Jusqu'ici, nous avons principalement considéré des systèmes dont l'Hamiltonien est indépendant du temps.

Dans de nombreuses situations physiques, le système est soumis à une excitation extérieure qui varie au cours du temps.

C'est notamment le cas d'un atome soumis à un champ électromagnétique oscillant, ou d'un spin soumis à un champ magnétique variable.

L'équation de Schrödinger conserve sa forme générale :

$$i\hbar\frac{d}{dt}|\psi(t)\rangle = \hat H(t)|\psi(t)\rangle$$

Mais l'expression de l'opérateur d'évolution devient plus complexe.

## **6.1. Pourquoi l'exponentielle simple ne suffit plus**

Si l'Hamiltonien dépend du temps, on pourrait être tenté d'écrire :

$$\hat U(t,t_0) \overset{?}{=} \exp\left[ -\frac{i}{\hbar} \int_{t_0}^{t}\hat H(t')dt' \right]$$

Cette expression n'est valable que lorsque les Hamiltoniens pris à des instants différents commutent entre eux :

$$[\hat H(t_1),\hat H(t_2)]=0$$

Dans le cas général, ils ne commutent pas.

Il faut alors tenir compte de l'ordre chronologique des opérateurs. On introduit un opérateur d'ordonnancement temporel, généralement noté $\mathcal T$, et l'on écrit formellement :

$$\boxed{ \hat U(t,t_0) = \mathcal T \exp\left[ -\frac{i}{\hbar} \int_{t_0}^{t}\hat H(t')dt' \right] }$$

Cette expression est à la base de nombreuses méthodes de calcul utilisées en physique quantique.

## **6.2. Théorie des perturbations dépendant du temps**

Un cas particulièrement important est celui d'un système dont l'Hamiltonien peut être décomposé en deux parties :

$$\hat H(t)=\hat H_0+\hat V(t)$$

où :

- $\hat H_0$ décrit le système non perturbé ;

- $\hat V(t)$ représente une interaction extérieure ou une perturbation.

On suppose que les états propres de $\hat H_0$ sont connus :

$$\hat H_0|n\rangle=E_n|n\rangle$$

La perturbation peut alors provoquer des transitions entre ces différents états.

En première approximation, la probabilité de transition d'un état initial $|i\rangle$ vers un état final $|f\rangle$ est :

$$\boxed{ P_{i\rightarrow f}(t) \simeq \frac{1}{\hbar^2} \left| \int_0^t \langle f|\hat V(t')|i\rangle e^{i\omega_{fi}t'}dt' \right|^2 }$$

avec :

$$\omega_{fi}=\frac{E_f-E_i}{\hbar}$$

Cette expression montre que les transitions dépendent de la fréquence de l'excitation extérieure et de ses éléments de matrice entre les états concernés.

Elle permet notamment de comprendre les phénomènes d'absorption et d'émission de rayonnement par les atomes.

Lorsque les états finaux appartiennent à un continuum et dans les conditions appropriées, on peut obtenir la règle d'or de Fermi, qui donne le taux de transition entre états quantiques.

Ces méthodes seront particulièrement utiles lorsque nous étudierons les systèmes quantiques et leurs interactions avec les champs électromagnétiques.

## **7. Bilan**

La dynamique quantique repose sur l'équation de Schrödinger :

$$i\hbar\frac{d}{dt}|\psi(t)\rangle = \hat H(t)|\psi(t)\rangle$$

Elle permet de déterminer l'évolution d'un système à partir de son état initial et de son Hamiltonien.

Nous avons dégagé plusieurs propriétés fondamentales :

- L'évolution d'un système quantique isolé est unitaire et conserve la norme de l'état.

- L'Hamiltonien est le générateur des translations temporelles.

- Les états propres d'un Hamiltonien indépendant du temps évoluent uniquement par une phase.

- Une superposition d'états propres peut présenter une évolution temporelle non stationnaire en raison de l'évolution des phases relatives.

- Les valeurs moyennes des observables suivent des équations qui établissent un lien avec la mécanique classique : c'est le théorème d'Ehrenfest.

- Les représentations de Schrödinger et de Heisenberg constituent deux descriptions équivalentes de la même évolution physique.

- Les Hamiltoniens dépendant du temps permettent de décrire les transitions entre états quantiques provoquées par des interactions extérieures.

La dynamique quantique constitue ainsi le lien entre le formalisme mathématique et les phénomènes physiques observables.

Elle permet notamment de comprendre la structure des spectres atomiques, les oscillations quantiques, les transitions entre niveaux d'énergie et les interactions entre matière et rayonnement.
