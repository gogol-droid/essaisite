# Les fondements

## Ch1. Pourquoi la thermodynamique ?

Imaginons un récipient contenant un gaz.

Il contient de l'ordre de $10^{23}$ particules. Chacune possède une position, une vitesse et une énergie. En principe, la mécanique classique pourrait décrire leur évolution individuelle.

Mais cette approche est rapidement impraticable.

La thermodynamique adopte une démarche différente : elle s'intéresse aux propriétés globales du système.

Par exemple :

- Sa température $T$.

- Sa pression $P$.

- Son volume $V$.

- Son énergie interne $U$.

- Son entropie $S$.

Ces grandeurs permettent de décrire l'état macroscopique du système.

**La thermodynamique ne cherche pas nécessairement à décrire comment le système évolue dans le détail. Elle cherche d'abord à déterminer quels états sont possibles et quels états sont des états d'équilibre.**

## 2. Le système thermodynamique

On appelle système thermodynamique une portion de l'univers que l'on décide d'étudier.

On distingue trois catégories :

### Système isolé

Aucun échange de matière ni d'énergie avec l'extérieur.

Exemple : un récipient parfaitement isolé thermiquement et mécaniquement.

### Système fermé

Il échange de l'énergie avec l'extérieur, mais pas de matière.

Exemple : un gaz enfermé dans un cylindre muni d'un piston.

### Système ouvert

Il échange de la matière et de l'énergie avec l'extérieur.

Exemple : une turbine traversée par un fluide.

Cette classification est importante parce que les échanges avec l'environnement déterminent les conditions d'évolution du système.

## État et équilibre

Un système est défini par des variables d'état telles que pression, volume, température et quantité de matière. À l'équilibre, ces grandeurs sont stables à l'échelle d'observation. Une transformation peut être lente et quasi statique, ou rapide et irréversible : cette distinction est essentielle pour interpréter les formules.

## Premier principe : conserver l'énergie

Le premier principe exprime la conservation de l'énergie : la variation d'énergie interne dépend de la chaleur reçue et du travail échangé. Pour un gaz, une compression peut augmenter la température, tandis qu'une détente peut la diminuer selon les échanges de chaleur avec l'extérieur.

## Deuxième principe : orienter les transformations

Le deuxième principe introduit l'entropie. Dans un système isolé, l'entropie ne décroît pas ; elle donne un sens aux transformations spontanées et limite le rendement des machines thermiques. Il est impossible de convertir intégralement la chaleur prélevée à une seule source en travail utile.

## Température, chaleur et applications

La température mesure l'état thermique ; la chaleur est une énergie transférée à cause d'une différence de température. Ne pas les confondre évite de nombreuses erreurs. Moteurs, pompes à chaleur et changements d'état illustrent concrètement les principes thermodynamiques.

## 3. Les variables d'état

Pour décrire un système, nous utilisons des grandeurs macroscopiques.

Prenons un gaz simple.

Son état peut être décrit par $(P,V,T,n)$,

où $n$ représente la quantité de matière, exprimée en moles.

Ces grandeurs ne sont cependant pas indépendantes.

Pour un gaz parfait :

$$
PV=nRT
$$

C'est une équation d'état, où $R$ est la constante des gaz parfaits.

Elle impose une relation entre les variables thermodynamiques.

Par exemple, si nous connaissons $P$, $V$ et $n$, nous pouvons déterminer $T$.

Il faut distinguer deux catégories de grandeurs :

- Les variables extensives : elles dépendent de la quantité de matière. Volume, énergie interne, entropie.

- Les variables intensives : elles ne dépendent pas de la taille du système. Pression, température, masse volumique.

Cette distinction sera particulièrement utile lorsque nous étudierons les mélanges et les changements de phase.

## 4. L'équilibre thermodynamique

Un système est à l'équilibre thermodynamique lorsque ses grandeurs macroscopiques ne présentent plus d'évolution spontanée et qu'il satisfait simultanément plusieurs conditions.

On distingue notamment :

### Équilibre thermique

La température est uniforme et il n'existe plus de transfert thermique spontané à l'intérieur du système.

### Équilibre mécanique

Les forces et les contraintes sont équilibrées. Dans un fluide au repos, la pression est notamment uniforme si l'on néglige les effets de champs extérieurs.

### Équilibre chimique

Les réactions chimiques ne présentent plus d'évolution nette spontanée.

### Équilibre de phase

Les différentes phases présentes (liquide, solide, gaz) sont en équilibre les unes avec les autres.

Un système peut être à l'équilibre thermique sans être à l'équilibre chimique. Il faut donc bien distinguer ces notions.

## Ch2 — L'énergie interne

Nous arrivons à la première des grandes fonctions thermodynamiques.

## 1. Définition physique

L'énergie interne, notée $U$, représente l'énergie microscopique totale contenue dans le système.

Elle comprend notamment :

- L'énergie cinétique d'agitation des particules.

- L'énergie potentielle associée à leurs interactions.

- Les énergies internes des molécules et des atomes (vibrations, rotations, excitations électroniques, etc.).

Elle exclut généralement l'énergie cinétique et l'énergie potentielle macroscopiques du système considéré dans son ensemble.

Pour un système constitué de particules :

$$
U=E_{\mathrm{micro}}
$$

Plus précisément, en mécanique statistique, on identifiera cette énergie interne à la moyenne statistique de l'énergie microscopique.

Il est important de comprendre que $U$ est une fonction d'état : sa variation ne dépend que de l'état initial et de l'état final.

## 2. Le premier principe

Le premier principe est une expression du principe de conservation de l'énergie.

Pour un système fermé, en négligeant les variations d'énergie cinétique et potentielle macroscopiques :

$$
\boxed{\Delta U=Q+W}
$$

Avec la convention suivante :

- $Q>0$ si le système reçoit de la chaleur.

- $W>0$ si le système reçoit du travail.

Par exemple, lorsqu'on comprime un gaz, on lui fournit du travail : son énergie interne peut augmenter.

Lorsqu'on le chauffe, on lui fournit de la chaleur : son énergie interne peut également augmenter.

Une précision importante : la chaleur et le travail ne sont pas des propriétés contenues dans le système. Ce sont deux modes de transfert d'énergie.

C'est une distinction conceptuelle fondamentale.

## Ch 3 — L'entropie

L'entropie $S$ est une fonction d'état extensive qui intervient dans le deuxième principe.

Pour une transformation réversible :

$$
\boxed{dS=\frac{\delta Q_{\mathrm{rev}}}{T}}
$$

Cette relation donne la variation infinitésimale d'entropie le long d'un chemin réversible.

Attention : $\delta Q_{\mathrm{rev}}$ désigne ici la chaleur infinitésimale échangée au cours d'un chemin réversible reliant deux états. La chaleur dépend du chemin suivi et n'est pas une fonction d'état.

L'entropie permet notamment de quantifier la dispersion de l'énergie et de caractériser les possibilités d'évolution spontanée d'un système.

Nous reviendrons longuement sur son interprétation.

## Ch 4 — La température absolue

La température est une grandeur intensive qui caractérise l'état thermique d'un système.

Mais il existe une définition beaucoup plus profonde, directement liée aux fonctions thermodynamiques :

$$
\boxed{\frac{1}{T}=
\left(\frac{\partial S}{\partial U}\right)_{V,N}}
$$

Cette expression est remarquable.

Elle signifie que la température est définie par la manière dont l'entropie varie lorsque l'on modifie l'énergie interne, à volume et nombre de particules constants.

Cette définition conduit naturellement à l'échelle Kelvin et à la notion de zéro absolu.

## Ch5 — Pourquoi la thermodynamique est-elle si puissante pour étudier les équilibres ?

Imaginons deux corps initialement à des températures différentes, placés dans un récipient isolé.

Ils échangent de la chaleur jusqu'à atteindre une température commune.

Comment déterminer cette température finale ?

On pourrait essayer de décrire tous les échanges microscopiques. Mais la thermodynamique nous donne une méthode beaucoup plus simple.

Le système étant isolé :

$$
U_{\mathrm{total}}=\mathrm{constante}
$$

Et le deuxième principe impose :

$$
\boxed{\Delta S_{\mathrm{total}}\geq 0}
$$

L'équilibre correspond à un maximum d'entropie compatible avec les contraintes imposées.

### Le principe fondamental de recherche de l'équilibre

Pour un système isolé, l'état d'équilibre stable maximise l'entropie sous les contraintes imposées.

$$
\boxed{S=S_{\max}}
$$

Pour d'autres conditions expérimentales, on utilisera d'autres potentiels thermodynamiques, dont l'énergie libre de Helmholtz et l'énergie libre de Gibbs.

Nous pourrons ainsi traiter :

- [La température d'équilibre entre deux corps](thermodynamique-classique-exemples-equilibre.html).

- [La pression d'équilibre entre deux compartiments](thermodynamique-classique-exemples-pression.html).

- La répartition des constituants dans un mélange.

- L'équilibre entre deux phases.

- Les réactions chimiques.

- Les transitions de phase.

Et même des problèmes plus originaux, comme l'équilibre d'un gaz dans un champ gravitationnel.
