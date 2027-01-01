# Formalisme quantique

## Introduction

La mécanique quantique repose sur un formalisme mathématique qui diffère profondément de celui de la mécanique classique.

En mécanique classique, l'état d'un système est décrit par un ensemble de grandeurs physiques, comme les positions et les vitesses de ses constituants. Connaître ces grandeurs à un instant donné permet, en principe, de déterminer leur évolution future à partir des équations du mouvement.

En mécanique quantique, l'état d'un système est représenté par un vecteur appartenant à un espace vectoriel complexe appelé **espace de Hilbert**. Cet état contient toute l'information accessible sur le système dans le cadre de la théorie.

Les grandeurs physiques mesurables, appelées observables, sont représentées par des opérateurs agissant sur cet espace. Les résultats des mesures sont généralement probabilistes et sont déterminés à partir de l'état quantique.

Ce formalisme s'articule autour de quelques notions fondamentales :

- Les espaces de Hilbert et les vecteurs d'état.

- Le principe de superposition.

- Les produits scalaires et la normalisation.

- Les représentations des états, notamment la fonction d'onde.

- La règle de Born, qui relie l'état quantique aux probabilités de mesure.

---

## 1. L'espace des états quantiques

### 1.1. Un espace vectoriel complexe

En mécanique quantique, les états physiques sont représentés par des vecteurs d'un espace vectoriel complexe.

Cela signifie que l'on peut combiner deux états $\left|\psi_1\right\rangle$ et $\left|\psi_2\right\rangle$ pour former un nouvel état :

$$  
\left|\psi\right\rangle =  
a\left|\psi_1\right\rangle+b\left|\psi_2\right\rangle  

$$
où $a$ et $b$ sont des nombres complexes.

Cette propriété constitue le **principe de superposition** : toute combinaison linéaire d'états possibles est également un état possible.

L'espace vectoriel doit être muni d'un produit scalaire et être complet pour la norme associée. Un tel espace est appelé espace de Hilbert.

### 1.2. La notation de Dirac

La notation de Dirac, introduite par le physicien Paul Dirac, est particulièrement adaptée au formalisme quantique.

Un vecteur d'état est noté :
$$

\left|\psi\right\rangle  

$$
On l'appelle un *ket*.

À chaque ket correspond un vecteur dual, noté :
$$

\left\langle\psi\right|  

$$
appelé *bra*.

Le produit scalaire de deux états s'écrit alors :
$$

\left\langle\phi\middle|\psi\right\rangle  

$$
C'est un nombre complexe qui mesure le recouvrement entre les deux états.

Le produit scalaire possède les propriétés suivantes :
$$
\left\langle\psi\middle|\phi\right\rangle^*
=\left\langle\phi\middle|\psi\right\rangle
$$

et

$$  
\left\langle\psi\middle|\psi\right\rangle\geq 0  

$$
Un état normalisé vérifie :
$$

\left\langle\psi\middle|\psi\right\rangle=1  

$$
La norme d'un état est donc :
$$
\|\psi\|=\sqrt{\left\langle\psi\middle|\psi\right\rangle}  

$$
La normalisation sera essentielle pour interpréter les coefficients de l'état comme des amplitudes de probabilité.

### 1.3. États orthogonaux

Deux états sont orthogonaux lorsque leur produit scalaire est nul :
$$

\left\langle\phi\middle|\psi\right\rangle=0  

$$
Ils représentent alors deux directions indépendantes dans l'espace de Hilbert.

Une famille d'états orthonormés vérifie :
$$

\left\langle\phi_i\middle|\phi_j\right\rangle  
=\delta_{ij}  

$$
où $\delta_{ij}$ est le symbole de Kronecker :
$$

\delta_{ij}=  
\begin{cases}  
1 & \text{si } i=j \\  
0 & \text{si } i\neq j  
\end{cases}  

$$
Une base orthonormée permet de décomposer n'importe quel état de l'espace considéré en une combinaison linéaire de ses vecteurs.

---

## 2. Le principe de superposition

Considérons un système dont l'espace des états est de dimension deux, avec deux états orthonormés $\left|0\right\rangle$ et $\left|1\right\rangle$.

Tout état du système peut s'écrire :
$$

\left|\psi\right\rangle  
=a\left|0\right\rangle+b\left|1\right\rangle  

$$
Les coefficients $a$ et $b$ sont des amplitudes de probabilité complexes.

La condition de normalisation impose :
$$

|a|^2+|b|^2=1  

$$
Il est important de distinguer une superposition quantique d'une simple incertitude classique.

Dans une situation classique, un système peut être dans l'état 0 ou dans l'état 1, sans que nous sachions lequel. Il s'agit alors d'une ignorance portant sur un état effectivement déterminé.

En mécanique quantique, une superposition est un état physique à part entière. Les deux amplitudes peuvent interférer et produire des effets qui ne peuvent pas être expliqués par une simple ignorance classique.

La phase relative entre les coefficients est donc physiquement importante.

Par exemple, les états :
$$

\left|\psi_+\right\rangle  
=\frac{1}{\sqrt{2}}  
\left(\left|0\right\rangle+\left|1\right\rangle\right)  

$$
et
$$

\left|\psi_-\right\rangle  
=\frac{1}{\sqrt{2}}  
\left(\left|0\right\rangle-\left|1\right\rangle\right)  

$$
ont les mêmes probabilités associées à la base $\{|0\rangle,|1\rangle\}$, mais ils sont deux états différents. Une mesure dans une autre base peut permettre de les distinguer.

Cette différence est une manifestation directe de l'interférence quantique.

---

## 3. La fonction d'onde : une représentation particulière de l'état

### 3.1. Représentation dans la base des positions

Pour une particule se déplaçant dans l'espace, on peut représenter son état quantique dans la base des positions.

La fonction d'onde est alors définie par :
$$

\psi(\mathbf r,t)=  
\left\langle\mathbf r\middle|\psi(t)\right\rangle  

$$
Elle est la projection du vecteur d'état sur l'état de position $\left|\mathbf r\right\rangle$.

La fonction d'onde est généralement complexe. Elle n'est pas directement une densité de matière ou une trajectoire de particule.

Son module au carré possède en revanche une interprétation probabiliste :
$$

|\psi(\mathbf r,t)|^2  

$$
représente la densité de probabilité de présence de la particule au voisinage de la position $\mathbf r$ à l'instant $t$.

La probabilité de trouver la particule dans un volume $V$ est :
$$

P(V)=\int_V |\psi(\mathbf r,t)|^2\,d^3r  

$$
La normalisation de l'état impose :
$$

\int_{\mathbb R^3}|\psi(\mathbf r,t)|^2\,d^3r=1  

$$
La fonction d'onde est donc une représentation de l'état quantique dans une base particulière, et non l'état quantique lui-même.

### 3.2. Décomposition dans la base des positions

Un état peut être reconstruit à partir de ses projections sur les états de position :
$$

|\psi(t)\rangle=  
\int_{\mathbb R^3}  
\psi(\mathbf r,t)|\mathbf r\rangle\,d^3r  

$$
Cette expression est l'équivalent continu d'une décomposition d'un vecteur sur une base orthonormée.

Dans une base discrète $\{|n\rangle\}$, on écrit de manière analogue :
$$

|\psi\rangle=\sum_n c_n|n\rangle  

$$
avec :
$$

c_n=\langle n|\psi\rangle  

$$
et, pour un état normalisé :
$$

\sum_n|c_n|^2=1  

$$
Les coefficients $c_n$ sont les amplitudes de probabilité associées aux différents états de la base.

---

## 4. La règle de Born : des amplitudes aux probabilités

Le formalisme quantique ne donne pas directement les résultats individuels des mesures. Il permet de calculer les probabilités des différents résultats possibles.

C'est la règle de Born qui établit le lien entre les amplitudes quantiques et les probabilités.

Considérons une base orthonormée $\{|n\rangle\}$ et un état :
$$

|\psi\rangle=\sum_n c_n|n\rangle  

$$
La probabilité d'obtenir le résultat associé à l'état $|n\rangle$ lors d'une mesure dans cette base est :
$$

P(n)=|c_n|^2  

$$
Or, puisque :
$$

c_n=\langle n|\psi\rangle  

$$
on obtient :
$$

P(n)=|\langle n|\psi\rangle|^2  

$$
Cette expression est fondamentale : la probabilité est le carré du module de l'amplitude de probabilité.

Pour un état normalisé, la somme des probabilités vaut un :
$$

\sum_n P(n)=1  

$$
Dans le cas d'une position continue, cette règle devient :
$$

P(\mathbf r\in V)=  
\int_V|\psi(\mathbf r)|^2\,d^3r  

$$
La règle de Born est une règle probabiliste. Elle ne signifie pas que la particule possède nécessairement une position inconnue parmi toutes celles possibles, comme dans une description classique.

---

## 5. La phase globale et la phase relative

Les coefficients d'un état quantique sont complexes. Ils peuvent donc posséder une phase.

Considérons un état :
$$

|\psi\rangle=a|0\rangle+b|1\rangle  

$$
Si l'on multiplie cet état par une phase globale :
$$

|\psi'\rangle=e^{i\alpha}|\psi\rangle  

$$
les probabilités de mesure ne changent pas :
$$
|e^{i\alpha}|^2|\langle n|\psi\rangle|^2
=|\langle n|\psi\rangle|^2
$$

Les deux vecteurs représentent donc le même état physique.

En revanche, la phase relative entre deux composantes peut avoir des conséquences physiques.

Par exemple :

$$  
|\psi\rangle=  
\frac{1}{\sqrt{2}}  
\left(|0\rangle+e^{i\varphi}|1\rangle\right)  

$$
La phase $\varphi$ peut modifier les résultats d'une mesure effectuée dans une autre base.

Cette distinction entre phase globale et phase relative est essentielle pour comprendre les phénomènes d'interférence.

---

## 6. Les systèmes à deux états

Les systèmes quantiques à deux états constituent un modèle particulièrement simple et utile.

Ils permettent notamment de décrire le spin d'une particule de spin $1/2$, la polarisation d'un photon ou certains systèmes atomiques.

Dans une base orthonormée $\{|0\rangle,|1\rangle\}$, un état général s'écrit :
$$

|\psi\rangle=a|0\rangle+b|1\rangle  

$$
On peut représenter cet état par un vecteur colonne :
$$

|\psi\rangle=  
\begin{pmatrix}  
a \\  
b  
\end{pmatrix}  

$$
Son état dual est le vecteur ligne :
$$

\langle\psi|=  
\begin{pmatrix}  
a^* & b^*  
\end{pmatrix}  

$$
La normalisation s'écrit alors :
$$

\langle\psi|\psi\rangle  
=|a|^2+|b|^2=1  

$$
Cette représentation matricielle permet de manipuler facilement les états et les opérateurs.

Pour un spin $1/2$, on choisit souvent la base des états propres de la composante $S_z$ :
$$

|+\rangle_z=  
\begin{pmatrix}  
1 \\  
0  
\end{pmatrix}  
\qquad  
|-\rangle_z=  
\begin{pmatrix}  
0 \\  
1  
\end{pmatrix}  

$$
Un état général du spin s'écrit alors :
$$

|\psi\rangle=a|+\rangle_z+b|-\rangle_z  

$$
Les probabilités de mesurer respectivement les valeurs $+\hbar/2$ et $-\hbar/2$ de $S_z$ sont $|a|^2$ et $|b|^2$.

Ce formalisme sera approfondi dans la sous-page consacrée au spin et au moment cinétique.

---

## 7. Les systèmes composés et le produit tensoriel

Lorsque l'on étudie plusieurs systèmes quantiques, l'espace des états du système global est construit à partir des espaces de Hilbert de chacun des sous-systèmes.

Pour deux systèmes A et B, on écrit :
$$

\mathcal H=\mathcal H_A\otimes\mathcal H_B  

$$
Le symbole $\otimes$ désigne le produit tensoriel.

Si le système A est dans l'état $|a\rangle$ et le système B dans l'état $|b\rangle$, l'état global est :
$$

|\psi\rangle=|a\rangle\otimes|b\rangle  

$$
On peut également écrire plus simplement :
$$

|\psi\rangle=|a\rangle_A|b\rangle_B  

$$
Mais tous les états du système global ne peuvent pas être écrits sous cette forme.

Un état qui ne peut pas être factorisé en un produit d'un état de A et d'un état de B est appelé **état intriqué**.

Cette propriété est au cœur de l'intrication quantique et des expériences de Bell.

Elle montre que l'état quantique d'un ensemble de particules peut contenir des corrélations qui ne se réduisent pas à la description indépendante de chacune d'elles.

---

## 8. États purs et états mixtes

Jusqu'ici, nous avons décrit les systèmes quantiques à l'aide d'un vecteur d'état unique. On parle alors d'un **état pur**.

Il existe cependant des situations dans lesquelles le système est décrit par un mélange statistique de plusieurs états possibles.

On parle alors d'un **état mixte**.

La description générale des états purs et mixtes utilise l'opérateur densité.

Pour un état pur $|\psi\rangle$, il est défini par :
$$

\rho=|\psi\rangle\langle\psi|  

$$
Pour un mélange statistique d'états $|\psi_i\rangle$, de probabilités $p_i$, il s'écrit :
$$

\rho=\sum_i p_i|\psi_i\rangle\langle\psi_i|  

$$
avec :
$$

p_i\geq0  
\qquad\text{et}\qquad  
\sum_i p_i=1  
$$

L'opérateur densité permet notamment de distinguer une superposition quantique d'un mélange statistique classique.

Cette distinction est importante dans l'étude de la décohérence et des systèmes quantiques en interaction avec leur environnement.

---

## Conclusion

Le formalisme quantique repose sur une structure mathématique cohérente :

- Les états physiques sont représentés par des vecteurs d'un espace de Hilbert complexe.

- Les combinaisons linéaires d'états sont des états possibles : c'est le principe de superposition.

- Les produits scalaires permettent de définir les amplitudes de probabilité et la normalisation.

- La fonction d'onde est une représentation particulière du vecteur d'état.

- La règle de Born permet de calculer les probabilités des résultats de mesure.

- Le produit tensoriel permet de décrire les systèmes composés et conduit à la notion d'intrication.

- L'opérateur densité généralise la description aux mélanges statistiques.

Ce formalisme constitue le langage mathématique de la mécanique quantique. Il reste à préciser comment les grandeurs physiques sont représentées et comment les mesures sont décrites.
