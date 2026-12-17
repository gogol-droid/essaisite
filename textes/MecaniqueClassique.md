# Mécanique classique

La mécanique classique décrit le mouvement des objets à notre échelle. Son idée directrice est simple : connaître l'état d'un système et les forces qui agissent sur lui permet de prévoir son évolution.
Mais cette simplicité est trompeuse. Tout le travail est dans deux mots : système et forces. Mal choisir le système, oublier une force, négliger un frottement, et la prévision devient fausse — même si le calcul est juste.
Cette page est donc une carte, pas un formulaire. Elle dit : par où commencer, quelles questions se poser, et où trouver les calculs détaillés.

Chaque sous-page suit la même méthode :

1) isoler le système ;

2) écrire les hypothèses explicitement ;

3) faire le calcul jusqu'au bout ;

4) vérifier : unités, cas limites, conservations ;

5) discuter : que se passe-t-il si on change une hypothèse ?
Si un résultat vous surprend, regardez presque toujours l'étape 2. C'est là que se cache la physique.

## Repérer le mouvement

La cinématique décrit position, vitesse et accélération sans chercher encore la cause du mouvement. Le choix d'un référentiel est essentiel : une trajectoire et une vitesse n'ont de sens qu'en précisant depuis quel observateur on les mesure.

Deux pièges classiques :

confondre trajectoire et mouvement : une même trajectoire peut être parcourue vite, lentement, dans un sens ou dans l'autre ;
l'accélération n'est pas simplement « la vitesse qui augmente », c'est la vitesse qui change — en valeur ou en direction. Un mouvement circulaire uniforme a une vitesse constante en norme, mais une accélération non nulle.

La dynamique relie ce mouvement aux interactions. La relation fondamentale est $\vec{F}=m\vec{a}$ : la résultante des forces impose une accélération proportionnelle et de même direction.

Attention au sens de lecture : $\vec{F}=m\vec{a}$ ne dit pas « la force crée le mouvement », elle dit « connaissant les forces, on peut calculer comment le mouvement change ». C'est une équation d'évolution, pas une définition de la force.

Simulation d'un satellite sous gravitation: progjava/Binet.html

Calcul de la trajectoire de deux corps autour de leur centre d'inertie et définition de la masse réduite, voir [l'orbite gravitationnelle à deux corps](mecanique-classique-exemples-calculs.html).

Calcul des oscillations forcées et résonance d'un oscillateur harmonique, voir [l'oscillateur harmonique](mecanique-classique-exemples-oscillateur.html).

## Les trois lois de Newton

**La première loi** , le principe d'inertie affirme qu'un objet conserve son repos ou son mouvement rectiligne uniforme lorsque la somme des forces est nulle.
Ce n'est pas une évidence. Pendant des siècles, on a cru qu'il fallait une force pour entretenir un mouvement. Newton dit l'inverse : il faut une force pour changer un mouvement. Le frottement nous trompe, parce qu'il est presque toujours là.
**La deuxième loi** qui ennonce la proportionalité entre le vecteur force et acceleration, quantifie la réponse d'un objet à une force.
Enfin, **la troisième loi**, le principe d'action-réaction rappelle que toute interaction est réciproque : Si un objet A exerce une force sur un objet B, alors B exerce sur A une force égale et opposée. Les deux forces ont même intensité et directions opposées, mais elles s'appliquent sur deux objets distincts — Conséquence pratique : sur un schéma de forces, chaque flèche doit avoir un auteur. Si une flèche n'a pas d'auteur identifiable, elle n'a pas sa place sur le schéma. Attention, action et réaction ont même intensité et directions opposées, mais s'appliquent sur deux objets distincts.

à retenir: Choisir le système, c'est choisir sur quel objet on écrit $\vec{F}=m\vec{a}$. Tout le reste en découle.

## Les grandeurs conservées

L'énergie mécanique associe l'énergie cinétique au mouvement et l'énergie potentielle à la position. En l'absence de frottements, elle se conserve : un pendule échange ainsi continuellement énergie potentielle et énergie cinétique.

Mais « en l'absence de frottements » est une hypothèse forte. Avec frottement, l'énergie mécanique ne disparaît pas : elle se transforme, en général en chaleur. C'est pour cela qu'un pendule réel finit par s'arrêter, et qu'un piston réel finit par s'immobiliser — même si, à court terme, il oscille.

La quantité de mouvement $\vec{p}=m\vec{v}$ se conserve pour un système isolé. Le moment cinétique joue un rôle analogue pour les rotations : il explique notamment la stabilité d'une toupie ou l'accélération d'un patineur qui rapproche ses bras.

Pourquoi chercher d'abord ce qui se conserve ?
Parce qu'une conservation, c'est une équation qu'on obtient sans résoudre le mouvement en détail. Avant tout calcul, demandez-vous : qu'est-ce qui ne change pas ici ? Souvent, la moitié du problème est déjà résolue.

Programme de simulation d'un système simple: progjava/Pendule.html

## Une méthode pour résoudre un problème

**Isoler le système** : quel objet, quel ensemble d'objets ? Qu'est-ce qui est extérieur ?

**Dessiner les forces** : toutes, et seulement celles qui agissent sur le système choisi.

**Choisir un référentiel et des axes** : le plus simple possible, quitte à ce qu'il ne soit pas « le plus naturel » au premier regard.

**Écrire la deuxième loi** selon ces axes.

**Utiliser les conditions initiales** : position et vitesse à $t=0$ ne sont pas des détails, ce sont elles qui sélectionnent une trajectoire parmi toutes celles que l'équation autorise.

**Vérifier** : unités, cas limites, symétries, conservations.
Deux vérifications valent mieux qu'un long calcul : si $m \to 0$ ou $m \to \infty$, le résultat reste-t-il raisonnable ? Si le frottement devient nul, retrouve-t-on le cas sans frottement ?

## Où la mécanique classique touche à ses limites

La mécanique classique marche remarquablement bien — tant qu'on reste dans son domaine : vitesses petites devant celle de la lumière, objets grands devant l'atome, frottements modélisables simplement.

Elle devient insuffisante quand :

le frottement ne se laisse pas résumer à un seul coefficient ;
le système est sensible aux conditions initiales — c'est le chaos ;
la chaleur entre en jeu : un piston qui bouge, ce n'est plus seulement de la mécanique, c'est aussi de la thermodynamique ;
les vitesses deviennent relativistes, ou les échelles quantiques.
Savoir où un modèle s'arrête, c'est aussi de la physique. Un bon calcul classique n'est pas celui qui prétend tout expliquer, c'est celui qui dit clairement ce qu'il suppose.

C'est exactement ce qui se passe avec deux gaz séparés par un piston mobile : à court terme, la mécanique suffit à décrire les oscillations du piston. À long terme, il faut aussi la thermique pour comprendre pourquoi les températures finissent par s'égaliser.

→ programme de simulation de deux gaz séparés par un piston:
progjava/gazpiston.html

## « Par où commencer ? »

Si vous débutez : cinématique → lois de Newton → pendule.
Si vous voulez un calcul complet : orbite à deux corps, puis oscillateur harmonique.
Si vous voulez voir où le modèle se discute : le piston et la pression d'équilibre.
Et dans tous les cas : commencez par le système, pas par la formule.
