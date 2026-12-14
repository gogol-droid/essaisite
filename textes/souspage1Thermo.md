# Équilibre thermique entre deux corps

Nous avons deux corps en contact thermique, constituant ensemble un système isolé.

On note :

- $m_1,m_2$ leurs masses ;

- $c_1,c_2$ leurs capacités calorifiques massiques (en J·kg⁻¹·K⁻¹) ;

- $T_1(t),T_2(t)$ leurs températures ;

- $T_1(0)=T_{10}$ et $T_2(0)=T_{20}$, avec $T_{10}>T_{20}$.

On suppose que les capacités calorifiques massiques sont constantes.

On néglige les pertes thermiques vers l'extérieur et les éventuels effets de changement de phase.

![Deux corps échangeant de la chaleur jusqu'à atteindre l'équilibre thermique](../photos/souspage1Thermo_dessin1.png)

L'objectif est de déterminer les fonctions $T_1(t)$ et $T_2(t)$.

## La loi du transfert thermique

Hypothèse :

\[
\Phi=\frac{\delta Q}{dt}
=k(T_1-T_2)
\]

Il faut une justification :

Cette relation est une forme de la loi de Newton du refroidissement, ou loi phénoménologique de transfert thermique.

Elle exprime que, dans certaines conditions, le flux thermique est proportionnel à la différence de température entre deux corps.

On peut la justifier à partir de la conduction thermique.

La loi de Fourier s'écrit :

\[
\vec j_Q=-\lambda\nabla T
\]

où $\lambda$ est la conductivité thermique et $\vec j_Q$ la densité de flux thermique.

Imaginons deux corps séparés par une interface conductrice d'épaisseur $e$, de surface $A$, avec un gradient thermique approximativement linéaire.

On obtient :

\[
\Phi=\frac{\lambda A}{e}(T_1-T_2)
\]

En posant :

\[
k=\frac{\lambda A}{e}
\]

on retrouve :

\[
\boxed{\Phi=k(T_1-T_2)}
\]

Ici, $k$ est une conductance thermique exprimée en W/K.

Attention : cette justification suppose notamment une géométrie simple et un régime de conduction quasi stationnaire. Dans un système réel, la conductance thermique peut dépendre de la géométrie, des interfaces et de la température.

Pour notre exercice, nous allons conserver cette loi linéaire.

## Application du premier principe

Définissons les capacités calorifiques totales des deux corps :

\[
\mathcal C_1=m_1c_1,\qquad
\mathcal C_2=m_2c_2
\]

Je distingue volontairement $c_i$, capacité massique, et $\mathcal C_i$, capacité totale, pour alléger les équations.

Le corps 1 cède de la chaleur au corps 2.

Pendant un intervalle \(dt\), le transfert élémentaire vaut :

\[
\delta Q=k(T_1-T_2)dt
\]

Pour le corps 1, le premier principe donne :

\[
dU_1=-\delta Q
\]

Or, avec une capacité calorifique constante :

\[
dU_1=\mathcal C_1dT_1
\]

D'où :

\[
\boxed{\mathcal C_1\frac{dT_1}{dt}
=-k(T_1-T_2)}
\]

De même, pour le corps 2 :

\[
dU_2=+\delta Q
\]

et donc :

\[
\boxed{\mathcal C_2\frac{dT_2}{dt}
=+k(T_1-T_2)}
\]

Nous obtenons ainsi un système de deux équations différentielles couplées :

\[
\begin{cases}
\displaystyle\frac{dT_1}{dt}
=-\frac{k}{\mathcal C_1}(T_1-T_2)
\\[6pt]
\displaystyle\frac{dT_2}{dt}
=+\frac{k}{\mathcal C_2}(T_1-T_2)
\end{cases}
\]

## Conservation de l'énergie

Additionnons les deux équations du premier principe :

\[
\mathcal C_1dT_1+\mathcal C_2dT_2=0
\]

En intégrant :

\[
\boxed{\mathcal C_1T_1+\mathcal C_2T_2=U_0}
\]

où \(U_0\) est une constante.

En remplaçant les capacités calorifiques :

\[
\boxed{m_1c_1T_1+m_2c_2T_2=U_0}
\]

Une petite précision : l'énergie interne absolue dépend du choix de la référence énergétique. Ici, nous utilisons une expression de l'énergie à une constante additive près. Cela ne change évidemment pas la conservation de l'énergie.

## Résolution du système différentiel

C'est le passage intéressant : plutôt que de résoudre directement les deux équations couplées, introduisons une nouvelle variable :

\[
\boxed{\theta=T_1-T_2}
\]

Elle représente l'écart de température entre les deux corps.

En dérivant :

\[
\frac{d\theta}{dt}
=\frac{dT_1}{dt}-\frac{dT_2}{dt}
\]

En utilisant nos deux équations :

\[
\frac{d\theta}{dt}
=-\frac{k}{\mathcal C_1}(T_1-T_2)
-\frac{k}{\mathcal C_2}(T_1-T_2)
\]

On factorise :

\[
\frac{d\theta}{dt}
=-k\left(\frac{1}{\mathcal C_1}
+\frac{1}{\mathcal C_2}\right)\theta
\]

Posons :

\[
\boxed{\alpha=k\left(
\frac{1}{\mathcal C_1}+
\frac{1}{\mathcal C_2}\right)}
\]

Nous avons alors une équation différentielle extrêmement simple :

\[
\boxed{\frac{d\theta}{dt}=-\alpha\theta}
\]

Sa solution est :

\[
\theta(t)=\theta(0)e^{-\alpha t}
\]

En revenant aux températures :

\[
\boxed{T_1(t)-T_2(t)
=(T_{10}-T_{20})e^{-\alpha t}}
\]

C'est déjà un résultat physique très intéressant : **l'écart de température décroît exponentiellement avec le temps.**

Et puisque \(k\), \(\mathcal C_1\) et \(\mathcal C_2\) sont positifs, \(\alpha\) est nécessairement positif.

## Détermination des températures individuelles

Il nous reste à déterminer \(T_1(t)\) et \(T_2(t)\).

Nous disposons de deux relations :

\[
\begin{cases}
\mathcal C_1T_1+\mathcal C_2T_2=U_0\\
T_1-T_2=(T_{10}-T_{20})e^{-\alpha t}
\end{cases}
\]

La première donne :

\[
T_2=\frac{U_0-\mathcal C_1T_1}{\mathcal C_2}
\]

En substituant dans la deuxième équation, on obtient :

\[
T_1(t)=
\frac{U_0}{\mathcal C_1+\mathcal C_2}
+
\frac{\mathcal C_2}{\mathcal C_1+\mathcal C_2}
(T_{10}-T_{20})e^{-\alpha t}
\]

Introduisons la température d'équilibre :

\[
\boxed{T_{\mathrm{eq}}=
\frac{\mathcal C_1T_{10}+\mathcal C_2T_{20}}
{\mathcal C_1+\mathcal C_2}}
\]

Nous pouvons finalement écrire :

## Solution complète

\[
\boxed{
T_1(t)=T_{\mathrm{eq}}+
(T_{10}-T_{\mathrm{eq}})e^{-\alpha t}
}
\]

\[
\boxed{
T_2(t)=T_{\mathrm{eq}}+
(T_{20}-T_{\mathrm{eq}})e^{-\alpha t}
}
\]

Avec :

\[
\boxed{
\alpha=k\frac{\mathcal C_1+\mathcal C_2}
{\mathcal C_1\mathcal C_2}
}
\]

Ou, en reprenant les notations initiales :

\[
\boxed{
\alpha=k\frac{m_1c_1+m_2c_2}
{m_1m_2c_1c_2}
}
\]

## Interprétation physique

Il y a trois vérifications intéressantes.

**À l'instant initial :**

\[
T_1(0)=T_{10},\qquad T_2(0)=T_{20}
\]

Les conditions initiales sont bien respectées.

**À l'équilibre :**

\[
\lim_{t\to\infty}T_1(t)
=\lim_{t\to\infty}T_2(t)=T_{\mathrm{eq}}
\]

La température finale est donc une moyenne pondérée des températures initiales, les pondérations étant les capacités calorifiques.

Un corps ayant une grande capacité calorifique influence davantage la température finale.

**La constante de temps :**

On peut définir :

\[
\boxed{\tau=\frac{1}{\alpha}
=\frac{\mathcal C_1\mathcal C_2}
{k(\mathcal C_1+\mathcal C_2)}}
\]

Au bout d'un temps \(\tau\), l'écart de température initial a été divisé par \(e\), soit environ 2,718.

C'est la constante de temps caractéristique du système.

![Évolution des températures des deux corps vers leur température d'équilibre](../photos/souspage2Thermo_dessin2.png)

## Et maintenant, une vérification particulièrement intéressante : le deuxième principe

Nous avons utilisé jusqu'ici uniquement le premier principe.

Mais notre modèle permet déjà de vérifier le deuxième principe !

L'entropie d'un corps dont la capacité calorifique est constante vérifie :

\[
dS_i=\frac{\delta Q_{\mathrm{rev}}}{T_i}
=\mathcal C_i\frac{dT_i}{T_i}
\]

Pour nos deux corps :

\[
dS_{\mathrm{tot}}=
\mathcal C_1\frac{dT_1}{T_1}
+\mathcal C_2\frac{dT_2}{T_2}
\]

Or :

\[
\mathcal C_1dT_1=-\delta Q
\]

\[
\mathcal C_2dT_2=+\delta Q
\]

D'où :

\[
dS_{\mathrm{tot}}
=\delta Q\left(\frac{1}{T_2}-\frac{1}{T_1}\right)
\]

En utilisant notre loi de transfert :

\[
\boxed{
\frac{dS_{\mathrm{tot}}}{dt}
=k(T_1-T_2)
\left(\frac{1}{T_2}-\frac{1}{T_1}\right)
}
\]

Soit encore :

\[
\boxed{
\frac{dS_{\mathrm{tot}}}{dt}
=k\frac{(T_1-T_2)^2}{T_1T_2}
\geq 0
}
\]

Deuxième principe vérifié

Voilà quelque chose de remarquable : notre modèle conduit spontanément à une augmentation de l'entropie totale.

L'entropie augmente tant que les températures sont différentes. Elle cesse d'augmenter lorsque l'équilibre thermique est atteint.

C'est une première illustration concrète de la thermodynamique comme science des états d'équilibre.

## Une question pour prolonger la réflexion

Supposons maintenant que les deux corps aient exactement la même capacité calorifique totale :

\[
\mathcal C_1=\mathcal C_2=\mathcal C
\]

La température d'équilibre devient :

\[
T_{\mathrm{eq}}=\frac{T_{10}+T_{20}}{2}
\]

Mais surtout, nous avons :

\[
\alpha=\frac{2k}{\mathcal C}
\]

Si nous doublons la conductance thermique \(k\), la température finale d'équilibre reste la même, seule la vitesse à laquelle le système l'atteint est modifiée.

Cette distinction entre les paramètres qui déterminent l'équilibre et ceux qui déterminent la dynamique d'approche de l'équilibre est fondamentale. Nous la retrouverons dans pratiquement tous les problèmes de thermodynamique.
