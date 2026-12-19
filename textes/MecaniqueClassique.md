# Mécanique classique

## Le point de vue de Newton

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

### Repérer le mouvement

La cinématique décrit position, vitesse et accélération sans chercher encore la cause du mouvement. Le choix d'un référentiel est essentiel : une trajectoire et une vitesse n'ont de sens qu'en précisant depuis quel observateur on les mesure.

Deux pièges classiques :

confondre trajectoire et mouvement : une même trajectoire peut être parcourue vite, lentement, dans un sens ou dans l'autre ;
l'accélération n'est pas simplement « la vitesse qui augmente », c'est la vitesse qui change — en valeur ou en direction. Un mouvement circulaire uniforme a une vitesse constante en norme, mais une accélération non nulle.

La dynamique relie ce mouvement aux interactions. La relation fondamentale est $\vec{F}=m\vec{a}$ : la résultante des forces impose une accélération proportionnelle et de même direction.

Attention au sens de lecture : $\vec{F}=m\vec{a}$ ne dit pas « la force crée le mouvement », elle dit « connaissant les forces, on peut calculer comment le mouvement change ». C'est une équation d'évolution, pas une définition de la force.

Simulation d'un satellite sous gravitation : [Binet.html](progjava/Binet.html)

Calcul de la trajectoire de deux corps autour de leur centre d'inertie et définition de la masse réduite, voir [l'orbite gravitationnelle à deux corps](mecanique-classique-exemples-calculs.html).

Calcul des oscillations forcées et résonance d'un oscillateur harmonique, voir [l'oscillateur harmonique](mecanique-classique-exemples-oscillateur.html).

### Les trois lois de Newton

**La première loi** , le principe d'inertie affirme qu'un objet conserve son repos ou son mouvement rectiligne uniforme lorsque la somme des forces est nulle.
Ce n'est pas une évidence. Pendant des siècles, on a cru qu'il fallait une force pour entretenir un mouvement. Newton dit l'inverse : il faut une force pour changer un mouvement. Le frottement nous trompe, parce qu'il est presque toujours là.
**La deuxième loi** qui énonce la proportionnalité entre le vecteur force et accélération, quantifie la réponse d'un objet à une force.
Enfin, **la troisième loi**, le principe d'action-réaction rappelle que toute interaction est réciproque. En mécanique classique, toute force a une origine matérielle : elle traduit l'interaction du système étudié avec un autre objet matériel. Si un objet A exerce une force sur un objet B, alors B exerce sur A une force égale et opposée. Les deux forces ont même intensité et directions opposées, mais elles s'appliquent sur deux objets distincts — Conséquence pratique : sur un schéma de forces, chaque flèche doit avoir un auteur. Si une flèche n'a pas d'auteur identifiable, elle n'a pas sa place sur le schéma.

à retenir: Choisir le système, c'est choisir sur quel objet on écrit $\vec{F}=m\vec{a}$. Tout le reste en découle.

### Les grandeurs conservées

L'énergie mécanique associe l'énergie cinétique au mouvement et l'énergie potentielle à la position. En l'absence de frottements, elle se conserve : un pendule échange ainsi continuellement énergie potentielle et énergie cinétique.

Mais « en l'absence de frottements » est une hypothèse forte. Avec frottement, l'énergie mécanique ne disparaît pas : elle se transforme, en général en chaleur. C'est pour cela qu'un pendule réel finit par s'arrêter, et qu'un piston réel finit par s'immobiliser — même si, à court terme, il oscille.

La quantité de mouvement $\vec{p}=m\vec{v}$ se conserve pour un système isolé. Le moment cinétique joue un rôle analogue pour les rotations : il explique notamment la stabilité d'une toupie ou l'accélération d'un patineur qui rapproche ses bras.

Pourquoi chercher d'abord ce qui se conserve ?
Parce qu'une conservation, c'est une équation qu'on obtient sans résoudre le mouvement en détail. Avant tout calcul, demandez-vous : qu'est-ce qui ne change pas ici ? Souvent, la moitié du problème est déjà résolue.

Programme de simulation d'un système simple : [Pendule.html](progjava/Pendule.html)

### Une méthode pour résoudre un problème

**Isoler le système** : quel objet, quel ensemble d'objets ? Qu'est-ce qui est extérieur ?

**Dessiner les forces** : toutes, et seulement celles qui agissent sur le système choisi.

**Choisir un référentiel et des axes** : le plus simple possible, quitte à ce qu'il ne soit pas « le plus naturel » au premier regard.

**Écrire la deuxième loi** selon ces axes.

**Utiliser les conditions initiales** : position et vitesse à $t=0$ ne sont pas des détails, ce sont elles qui sélectionnent une trajectoire parmi toutes celles que l'équation autorise.

**Vérifier** : unités, cas limites, symétries, conservations.
Deux vérifications valent mieux qu'un long calcul : si $m \to 0$ ou $m \to \infty$, le résultat reste-t-il raisonnable ? Si le frottement devient nul, retrouve-t-on le cas sans frottement ?

### Où la mécanique classique touche à ses limites

La mécanique classique marche remarquablement bien — tant qu'on reste dans son domaine : vitesses petites devant celle de la lumière, objets grands devant l'atome, frottements modélisables simplement.

Elle devient insuffisante quand :

le frottement ne se laisse pas résumer à un seul coefficient ;
le système est sensible aux conditions initiales — c'est le chaos ;
la chaleur entre en jeu : un piston qui bouge, ce n'est plus seulement de la mécanique, c'est aussi de la thermodynamique ;
les vitesses deviennent relativistes, ou les échelles quantiques.
Savoir où un modèle s'arrête, c'est aussi de la physique. Un bon calcul classique n'est pas celui qui prétend tout expliquer, c'est celui qui dit clairement ce qu'il suppose.

C'est exactement ce qui se passe avec deux gaz séparés par un piston mobile : à court terme, la mécanique suffit à décrire les oscillations du piston. À long terme, il faut aussi la thermique pour comprendre pourquoi les températures finissent par s'égaliser.

→ programme de simulation de deux gaz séparés par un piston : [gazpiston.html](progjava/gazpiston.html)

### « Par où commencer ? »

Si vous débutez : cinématique → lois de Newton → pendule.
Si vous voulez un calcul complet : orbite à deux corps, puis oscillateur harmonique.
Si vous voulez voir où le modèle se discute : le piston et la pression d'équilibre.
Et dans tous les cas : commencez par le système, pas par la formule.

## Un autre point de vue, le lagrangien

**Lagrange : quand Newton devient trop lourd**
Newton est parfait pour un point, une force, un mouvement. Mais dès qu'on a des liaisons — tiges rigides, poulies, glissières — il faut calculer des forces de contrainte qu'on ne cherche même pas à connaître.

Lagrange propose un autre chemin : choisir des coordonnées qui respectent déjà les contraintes, puis travailler avec l'énergie.

Pour le double pendule, on n'a besoin que de deux nombres : les deux angles $\theta_1$ et $\theta_2$. On écrit $L = T - V$, différence entre l'énergie cinétique et l'énergie potentielle et on applique une seule formule, et on obtient les deux équations du mouvement, sans jamais calculer les tensions.

**l'idée d'action**
C'est un concept profond, dont le champ d'application s'étend au-delà de la mécanique classique.

On définit l'**action** entre deux instants $t_1$ et $t_2$ :

$$
S=\int_{t_1}^{t_2} L\,dt=\int_{t_1}^{t_2}(T-V)\,dt
$$

Le principe de moindre action, plus exactement principe d'action stationnaire, dit :

> Entre toutes les trajectoires imaginables qui relient la même configuration de départ à la même configuration d'arrivée, la trajectoire réellement suivie est celle qui rend l'action $S$ stationnaire.

Les équations de Lagrange sont exactement la traduction mathématique de ce principe.

### Le cycliste, pour fixer les idées

Imaginez un cycliste qui part de chez lui à midi et doit arriver chez sa tante à 14 h pile, dans le même village. Pendant ces deux heures, il gagne des points en s'éloignant de la mairie, mais il se fatigue comme le carré de sa vitesse. S'il reste près de la mairie, il ne se fatigue pas mais ne gagne rien. S'il part très loin, il gagne beaucoup de points, mais le retour en catastrophe lui coûtera très cher, car rouler deux fois plus vite coûte quatre fois plus cher. Le bon trajet est un compromis sur tout le parcours. Le lagrangien $L=T-V$ est ce bilan instantané, coût moins gain, et l'action $S=\int L\,dt$ est le bilan total. La particule, elle, ne planifie rien : l'analogie sert seulement à comprendre la structure mathématique.

### Le changement de point de vue

En optimisation ordinaire, on cherche un nombre $x$ qui minimise une fonction $f(x)$. La condition est :

$$f'(x)=0$$

En calcul des variations, on cherche une **fonction** $q(t)$ qui rend stationnaire une **fonctionnelle**, c'est-à-dire un nombre qui dépend de toute la fonction :

$$S[q]=\int_{t_1}^{t_2} F(q,\dot q,t)\,dt$$

Ici :

- $q(t)$ est la trajectoire, ou la courbe, inconnue ;
- $\dot q(t)$ est sa dérivée ;
- $F$ est le coût instantané, ou l'intégrande ;
- $S[q]$ est le coût total accumulé.

En mécanique, $F=L=T-V$. Pour le cycliste, $F$ est fatigue moins gain. Pour la brachistochrone, $F$ sera lié au temps de parcours.

On impose en général les extrémités :

$$q(t_1)=q_1, \qquad q(t_2)=q_2$$

Question : quelle fonction $q(t)$ rend $S[q]$ stationnaire ?

#### L'idée : déformer un peu la trajectoire

Supposons qu'on ait une trajectoire candidate $q(t)$. On la déforme légèrement :

$$q(t) \longrightarrow q(t)+\varepsilon\eta(t)$$

où :

- $\varepsilon$ est un petit nombre ;
- $\eta(t)$ est une déformation arbitraire, mais qui respecte les extrémités fixées.

Donc :

$$\eta(t_1)=0, \qquad \eta(t_2)=0$$

On ne déplace ni le départ ni l'arrivée. On déforme seulement l'intérieur du trajet. Pour le cycliste : même départ à 12 h, même arrivée à 14 h, mais un itinéraire légèrement différent entre les deux.

On regarde alors comment $S$ change au premier ordre en $\varepsilon$. Si $q(t)$ est vraiment stationnaire, ce changement du premier ordre doit être nul, quelle que soit la déformation $\eta(t)$.

C'est l'analogue de $f'(x)=0$ : au minimum, une petite variation de $x$ ne change $f$ qu'au second ordre.

#### Le calcul, une fois pour toutes

On écrit :

$$S(\varepsilon)=\int_{t_1}^{t_2} F(q+\varepsilon\eta,\dot q+\varepsilon\dot\eta,t)\,dt$$

On dérive par rapport à $\varepsilon$, puis on fait $\varepsilon=0$ :

$$\left.\frac{dS}{d\varepsilon}\right|_{\varepsilon=0}=\int_{t_1}^{t_2}\left(\frac{\partial F}{\partial q}\eta+\frac{\partial F}{\partial\dot q}\dot\eta\right)dt$$

On veut que ce soit nul pour toute déformation $\eta$ nulle aux extrémités.

Le terme gênant est celui en $\dot\eta$, car on voudrait factoriser $\eta$ partout. On intègre par parties :

$$\int_{t_1}^{t_2}\frac{\partial F}{\partial\dot q}\dot\eta\,dt=\left[\frac{\partial F}{\partial\dot q}\eta\right]_{t_1}^{t_2}-\int_{t_1}^{t_2}\frac{d}{dt}\left(\frac{\partial F}{\partial\dot q}\right)\eta\,dt$$

Le terme de bord est nul, parce que $\eta(t_1)=\eta(t_2)=0$. C'est exactement là qu'on utilise les extrémités fixées.

Il reste :

$$\delta S=\int_{t_1}^{t_2}\left[\frac{\partial F}{\partial q}-\frac{d}{dt}\left(\frac{\partial F}{\partial\dot q}\right)\right]\eta(t)\,dt=0$$

Et ceci doit être vrai pour **toute** déformation $\eta(t)$.

La seule façon, c'est que le crochet soit nul partout :

$$\frac{d}{dt}\left(\frac{\partial F}{\partial\dot q}\right)-\frac{\partial F}{\partial q}=0$$

Voilà l'équation d'Euler-Lagrange. En mécanique, $F=L$, et on retrouve l'équation de Lagrange.

Le raisonnement intuitif est le suivant : si le crochet était positif quelque part, on pourrait choisir une déformation $\eta$ concentrée là, positive, et $\delta S$ ne serait pas nul. Donc le crochet doit s'annuler en chaque instant.

#### Le lagrangien

Pour les systèmes mécaniques usuels, on définit :

$$
L = T - V
$$

où :

- $T$ est l'énergie cinétique totale ;
- $V$ est l'énergie potentielle totale, quand les forces dérivent d'un potentiel, par exemple la pesanteur ou un ressort.

Attention au signe : c'est bien $T-V$, pas $T+V$. L'énergie mécanique totale, elle, vaut $E=T+V$. Le lagrangien n'est pas l'énergie. C'est un objet de calcul, mais un objet pratique et efficace.

Toute la mécanique du système est contenue dans une seule fonction :

$$
L(q_1,\dots,q_n,\dot q_1,\dots,\dot q_n,t)
$$

#### Les équations de Lagrange

Pour chaque coordonnée généralisée $q_i$, on écrit :

$$
\frac{d}{dt}\left(\frac{\partial L}{\partial \dot q_i}\right)-\frac{\partial L}{\partial q_i}=0
$$

Il y a donc une équation par degré de liberté.

C'est tout. Toute la méthode tient dans cette formule.

La recette pratique devient :

1. Choisir les coordonnées généralisées $q_i$.
2. Écrire les positions en fonction des $q_i$.
3. Calculer $T$.
4. Calculer $V$.
5. Former $L=T-V$.
6. Appliquer l'équation de Lagrange pour chaque $q_i$.
7. On obtient les équations du mouvement.

On ne dessine plus les forces de liaison. On ne projette plus de vecteurs. On dérive une fonction scalaire.

C'est une façon très différente de penser la mécanique : Newton dit « à chaque instant, la force produit l'accélération », Lagrange dit « sur tout le trajet, la nature choisit la trajectoire qui rend $\int (T-V)\,dt$ stationnaire ».

Historiquement, ce n'est pas Lagrange qui a inventé l'idée d'un coup. On peut raconter la filiation ainsi, sans trop la simplifier :

1. **Fermat** : la lumière suit le trajet de durée stationnaire. D'où la réfraction.

2. **Le problème de la brachistochrone**, posé par Jean Bernoulli en 1696 : quelle courbe fait descendre une bille le plus vite possible entre deux points ? Là, on ne cherche plus un nombre optimal, on cherche une **courbe** optimale. Le temps de parcours est une intégrale qui dépend de la courbe et de sa pente, donc de $q$ et de $q'$.

3. **Euler, puis Lagrange** : ils créent le calcul des variations, l'outil général pour optimiser une intégrale du type $\int\; F(q,q',t)\,dt$. L'équation d'Euler-Lagrange en sort.

4. **Maupertuis, puis Hamilton** : ils reconnaissent que la mécanique elle-même peut s'écrire sous cette forme, avec $F=L=T-V$.

Le saut conceptuel, c'est donc :

> Au lieu de demander « quelle force agit maintenant ? », on demande « quel trajet complet rend stationnaire un bilan accumulé le long du trajet ? »
> Imaginez un cycliste qui doit partir à midi et arriver à 14 h, mais qui gagne des points en s'éloignant de la mairie et se fatigue comme le carré de sa vitesse. Il ne choisira ni de rester sur place, ni de sprinter très loin et revenir en catastrophe : il cherchera le meilleur compromis sur tout le trajet. Le lagrangien $L=T-V$ est exactement ce bilan instantané, coût moins gain, et l'action $S=\int\; L\,dt$ est le bilan total. La mécanique de Lagrange dit que la trajectoire réelle est celle qui rend ce bilan stationnaire.

Dans la vision newtonienne, on donne à un instant :

- les positions ;
- les vitesses ;
- les lois des forces.

Alors, « en principe », tout le futur est déterminé. C'est le fameux démon de Laplace : un esprit qui connaîtrait parfaitement l'état de l'univers à un instant et toutes les lois pourrait calculer tout le passé et tout l'avenir.

Mais « en principe » cache deux difficultés très réelles :

- on ne connaît jamais les conditions initiales avec une précision infinie ;
- même si les lois sont déterministes, le calcul peut devenir pratiquement impossible, par exemple dans un système chaotique comme le double pendule, où une erreur minuscule grandit exponentiellement.

> **Un peu de philosophie : le futur découle-t-il du présent ?**
>
> La formulation de Newton part des conditions initiales : position et vitesse maintenant, lois des forces, et le futur en découle. Celle de Lagrange semble faire l'inverse : on fixe le départ, l'arrivée et la durée, et la trajectoire en découle. Faut-il y voir une finalité dans la nature, comme si la particule savait où elle doit aller ?
>
> En mécanique classique, non. Les deux formulations décrivent la même trajectoire, elles ne font que coder l'information différemment : par la vitesse de départ, ou par le point d'arrivée. Le cycliste qui doit arriver chez sa tante à 14 h planifie vraiment. La particule, elle, ne planifie rien.
>
> Reste une question plus profonde. Même si les lois classiques sont déterministes, nous ne connaissons jamais les conditions initiales parfaitement, et le chaos amplifie les plus petites erreurs. Déterministe ne veut donc pas dire prévisible. Et la mécanique quantique, où toutes les trajectoires contribuent avec un poids $e^{iS/\hbar}$, rouvre la question : l'univers est-il, au fond, parfaitement déterministe, ou seulement en apparence à notre échelle ? La mécanique classique ne permet pas de trancher. Elle permet au moins de poser la question proprement.

##### Le rapprochement avec la mécanique quantique est réel, mais pas là où on l'attend

En mécanique quantique, dans la formulation de Feynman, on calcule l'amplitude de probabilité pour aller d'un point de départ à un point d'arrivée en sommant sur **toutes** les trajectoires imaginables, chacune avec un poids :

$$e^{iS/\hbar}$$

où $S$ est précisément l'action classique $\int (T-V)\,dt$ de cette trajectoire.

Toutes les trajectoires contribuent, mais elles interfèrent. Quand $\hbar$ est très petit devant les actions en jeu, les contributions se détruisent presque toutes, sauf autour de la trajectoire où $S$ est stationnaire. On retrouve alors la trajectoire classique.

Donc :

- **classique** : une trajectoire, celle d'action stationnaire ;
- **quantique, à la Feynman** : toutes les trajectoires, pondérées par $e^{iS/\hbar}$, et la trajectoire classique émerge par interférences.

En revanche, la mécanique quantique ne dit pas simplement « on fixe l'arrivée et la trajectoire en découle ». Elle dit : si on prépare un état initial et qu'on mesure une position finale, on peut calculer une probabilité d'obtenir tel résultat. Le résultat individuel n'est pas déterminé par la théorie standard. C'est là qu'entre l'indéterminisme quantique, ou du moins le débat sur son interprétation.

Il faut donc éviter de confondre :

- formulation par conditions aux limites, qui existe déjà en classique et reste déterministe ;
- indéterminisme quantique, qui concerne les résultats de mesure.

## Passons aux exemples

### Le pendule simple

Avec Lagrange, le pendule n'a en réalité qu'un seul degré de liberté, son angle $\theta$. La longueur du fil est fixe, le calcul de la tension n'est pas nécessaire pour décrire le mouvement.

Masse $m$, longueur $\ell$, angle $\theta$ par rapport à la verticale.

La vitesse vaut $\ell\dot\theta$, donc :

$$
T=\frac12 m\ell^2\dot\theta^2
$$

Si on prend l'origine des potentiels au point le plus bas :

$$
V=mg\ell(1-\cos\theta)
$$

À une constante près, on peut aussi écrire $V=-mg\ell\cos\theta$. Une constante dans $V$ ne change pas les équations, car elle disparaît quand on dérive.

Donc :

$$
L=\frac12 m\ell^2\dot\theta^2+mg\ell\cos\theta
$$

Lagrange pour $q=\theta$ :

$$
\frac{\partial L}{\partial \dot\theta}=m\ell^2\dot\theta, \qquad \frac{d}{dt}\left(\frac{\partial L}{\partial \dot\theta}\right)=m\ell^2\ddot\theta, \qquad \frac{\partial L}{\partial\theta}=-mg\ell\sin\theta
$$

Donc :

$$
m\ell^2\ddot\theta+mg\ell\sin\theta=0
$$

soit :

$$
\ddot\theta+\frac{g}{\ell}\sin\theta=0
$$

C'est l'équation exacte du pendule, sans approximation des petits angles, et sans jamais avoir calculé la tension du fil.

Si $\theta$ est petit, $\sin\theta\simeq\theta$, et on retrouve l'oscillateur harmonique :

$$
\ddot\theta+\frac{g}{\ell}\theta\simeq 0
$$

Remarquez le point essentiel : la non-linéarité du pendule tient dans ce $\sin\theta$. C'est elle qui, dans le double pendule, finira par produire le chaos.

### L'oscillateur harmonique

Masse $m$, ressort de raideur $k$, position $x$ comptée depuis l'équilibre.

$$
T=\frac12 m\dot x^2, \qquad V=\frac12 kx^2
$$

Donc :

$$
L=\frac12 m\dot x^2-\frac12 kx^2
$$

On applique Lagrange pour $q=x$ :

$$
\frac{\partial L}{\partial \dot x}=m\dot x, \qquad \frac{d}{dt}\left(\frac{\partial L}{\partial \dot x}\right)=m\ddot x, \qquad \frac{\partial L}{\partial x}=-kx
$$

Donc :

$$
m\ddot x+kx=0
$$

On retrouve l'équation connue. Rien de nouveau ici, sinon la méthode.

### Le double pendule

Ici, la deuxième masse est accrochée à la première. Ce n'est pas deux pendules couplés par un ressort : le couplage viendra surtout de l'énergie cinétique, via un terme croisé en $\dot\theta_1\dot\theta_2\cos(\theta_1-\theta_2)$.

#### 1. Le système et les coordonnées généralisées

On prend :

- une première masse $m_1$, au bout d'une tige rigide de longueur $\ell_1$ ;
- une deuxième masse $m_2$, au bout d'une tige rigide de longueur $\ell_2$, accrochée à $m_1$ ;
- $\theta_1$ : angle de la première tige par rapport à la verticale descendante ;
- $\theta_2$ : angle de la deuxième tige par rapport à la verticale descendante.

Il y a 2 degrés de liberté :

$$q_1=\theta_1, \qquad q_2=\theta_2$$

On place l'origine au pivot fixe, $x$ horizontal, $y$ vertical vers le haut.

Positions :

$$x_1=\ell_1\sin\theta_1, \qquad y_1=-\ell_1\cos\theta_1$$

$$x_2=\ell_1\sin\theta_1+\ell_2\sin\theta_2, \qquad y_2=-\ell_1\cos\theta_1-\ell_2\cos\theta_2$$

#### 2. Énergie cinétique T

$$v_1^2=\ell_1^2\dot\theta_1^2$$

$$v_2^2=\ell_1^2\dot\theta_1^2+\ell_2^2\dot\theta_2^2+2\ell_1\ell_2\dot\theta_1\dot\theta_2\cos(\theta_1-\theta_2)$$

***pourquoi ce terme croisé?***

La vitesse de $m_2$ se décompose en :

$$\vec v_2 = \vec v_1 + \vec v_{2/1}$$

où $\vec v_{2/1}$ est la vitesse de $m_2$ par rapport à $m_1$, c'est-à-dire la vitesse due à la rotation de la deuxième tige autour de $m_1$.

Leurs normes sont immédiates :

$$|\vec v_1|=\ell_1|\dot\theta_1|, \qquad |\vec v_{2/1}|=\ell_2|\dot\theta_2|$$

Et surtout, leurs directions sont perpendiculaires respectivement à la première et à la deuxième tige. L'angle entre $\vec v_1$ et $\vec v_{2/1}$ est donc le même que l'angle entre les deux tiges, c'est-à-dire, au signe près :

$$\theta_1-\theta_2$$

Il ne reste plus qu'à appliquer Al-Kashi, c'est-à-dire la loi des cosinus, au triangle des vitesses :

$$v_2^2=v_1^2+v_{2/1}^2+2\,v_1v_{2/1}\cos(\theta_1-\theta_2)$$

En remplaçant par les expressions signées $\ell_1\dot\theta_1$ et $\ell_2\dot\theta_2$, on obtient directement :

$$v_2^2=\ell_1^2\dot\theta_1^2+\ell_2^2\dot\theta_2^2+2\ell_1\ell_2\dot\theta_1\dot\theta_2\cos(\theta_1-\theta_2)$$

Le terme croisé en $\cos(\theta_1-\theta_2)$ est le cœur du couplage. Il dit que la vitesse de $m_2$ dépend de l'angle relatif des deux tiges.

Donc :

$$T=\frac12(m_1+m_2)\ell_1^2\dot\theta_1^2+\frac12m_2\ell_2^2\dot\theta_2^2+m_2\ell_1\ell_2\dot\theta_1\dot\theta_2\cos(\theta_1-\theta_2)$$

#### 3. Énergie potentielle V

Avec $y$ vers le haut, $V=mgy$ :

$$V=-(m_1+m_2)g\ell_1\cos\theta_1-m_2g\ell_2\cos\theta_2$$

#### 4. Le lagrangien L=T-V

$$L=\frac12(m_1+m_2)\ell_1^2\dot\theta_1^2+\frac12m_2\ell_2^2\dot\theta_2^2+m_2\ell_1\ell_2\dot\theta_1\dot\theta_2\cos(\theta_1-\theta_2)+(m_1+m_2)g\ell_1\cos\theta_1+m_2g\ell_2\cos\theta_2$$

L est considérée ensuite comme une fonction de quatre variables indépendantes : $\theta_1,\theta_2,\dot\theta_1,\dot\theta_2$.

On va appliquer deux fois :

$$\frac{d}{dt}\left(\frac{\partial L}{\partial\dot q_i}\right)-\frac{\partial L}{\partial q_i}=0$$

#### 5. Équation pour $\theta_1$

D'abord la dérivée partielle par rapport à $\dot\theta_1$, en gardant $\theta_1,\theta_2,\dot\theta_2$ constants :

$$\frac{\partial L}{\partial\dot\theta_1}=(m_1+m_2)\ell_1^2\dot\theta_1+m_2\ell_1\ell_2\dot\theta_2\cos(\theta_1-\theta_2)$$

C'est le moment conjugué $p_1$. Remarquez qu'il ne dépend pas seulement de $\dot\theta_1$ : il contient aussi $\dot\theta_2$. Les deux pendules sont couplés dès le niveau des moments.

Ensuite, dérivée totale par rapport au temps, le long du mouvement réel :

$$\frac{d}{dt}\left(\frac{\partial L}{\partial\dot\theta_1}\right)=(m_1+m_2)\ell_1^2\ddot\theta_1+m_2\ell_1\ell_2\ddot\theta_2\cos(\theta_1-\theta_2)-m_2\ell_1\ell_2\dot\theta_2\sin(\theta_1-\theta_2)(\dot\theta_1-\dot\theta_2)$$

Puis la dérivée partielle par rapport à $\theta_1$, en gardant $\dot\theta_1,\dot\theta_2,\theta_2$ constants :

$$\frac{\partial L}{\partial\theta_1}=-m_2\ell_1\ell_2\dot\theta_1\dot\theta_2\sin(\theta_1-\theta_2)-(m_1+m_2)g\ell_1\sin\theta_1$$

On soustrait, et après simplification des termes en $\dot\theta_1\dot\theta_2$, on obtient la première équation du mouvement :

$$(m_1+m_2)\ell_1\ddot\theta_1+m_2\ell_2\ddot\theta_2\cos(\theta_1-\theta_2)+m_2\ell_2\dot\theta_2^2\sin(\theta_1-\theta_2)+(m_1+m_2)g\sin\theta_1=0$$

#### 6. Équation pour $\theta_2$

Même méthode.

Dérivée partielle par rapport à $\dot\theta_2$, à $\theta_1,\theta_2,\dot\theta_1$ constants :

$$\frac{\partial L}{\partial\dot\theta_2}=m_2\ell_2^2\dot\theta_2+m_2\ell_1\ell_2\dot\theta_1\cos(\theta_1-\theta_2)$$

Dérivée totale en temps :

$$\frac{d}{dt}\left(\frac{\partial L}{\partial\dot\theta_2}\right)=m_2\ell_2^2\ddot\theta_2+m_2\ell_1\ell_2\ddot\theta_1\cos(\theta_1-\theta_2)-m_2\ell_1\ell_2\dot\theta_1\sin(\theta_1-\theta_2)(\dot\theta_1-\dot\theta_2)$$

Dérivée partielle par rapport à $\theta_2$, à $\dot\theta_1,\dot\theta_2,\theta_1$ constants. Attention au signe : dériver $\cos(\theta_1-\theta_2)$ par rapport à $\theta_2$ donne $+\sin(\theta_1-\theta_2)$.

$$\frac{\partial L}{\partial\theta_2}=+m_2\ell_1\ell_2\dot\theta_1\dot\theta_2\sin(\theta_1-\theta_2)-m_2g\ell_2\sin\theta_2$$

Après soustraction et simplification, deuxième équation du mouvement :

$$\ell_2\ddot\theta_2+\ell_1\ddot\theta_1\cos(\theta_1-\theta_2)-\ell_1\dot\theta_1^2\sin(\theta_1-\theta_2)+g\sin\theta_2=0$$

#### 7. Résultat

Les deux équations sont **couplées** : $\ddot\theta_1$ dépend de $\ddot\theta_2$, et réciproquement. Elles sont aussi **non linéaires** : $\sin\theta_1$, $\sin\theta_2$, $\cos(\theta_1-\theta_2)$, $\dot\theta_1^2$, $\dot\theta_2^2$.

C'est cette non-linéarité qui rend le chaos possible à grande amplitude.

Pour une simulation, on les réécrit sous forme matricielle, afin d'isoler $\ddot\theta_1$ et $\ddot\theta_2$ à chaque pas de temps :

$$\begin{pmatrix} (m_1+m_2)\ell_1 & m_2\ell_2\cos(\theta_1-\theta_2) \\ \ell_1\cos(\theta_1-\theta_2) & \ell_2 \end{pmatrix} \begin{pmatrix} \ddot\theta_1 \\ \ddot\theta_2 \end{pmatrix} = \begin{pmatrix} -m_2\ell_2\dot\theta_2^2\sin(\theta_1-\theta_2)-(m_1+m_2)g\sin\theta_1 \\ \ell_1\dot\theta_1^2\sin(\theta_1-\theta_2)-g\sin\theta_2 \end{pmatrix}$$

À chaque instant, connaissant $\theta_1,\theta_2,\dot\theta_1,\dot\theta_2$, on inverse cette matrice $2\times2$, on obtient les accélérations angulaires, et on avance d'un petit pas de temps. C'est exactement ce que fait le programme de simulation ci dessous.

#### Vérification rapide

Si les angles sont petits, $\sin\theta\simeq\theta$, $\cos(\theta_1-\theta_2)\simeq1$, et les termes en $\dot\theta^2$ sont négligeables au second ordre. Les équations deviennent linéaires : on retrouve deux oscillateurs couplés, avec modes normaux et battements, sans chaos.

Le chaos n'apparaît que lorsqu'on sort de cette approximation.

Pour voir une simulation du double pendule : [Double-Pendule.html](progjava/Double-Pendule.html)
