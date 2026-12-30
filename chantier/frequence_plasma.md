# Calcul de la fréquence plasma électronique

La fréquence plasma électronique est la fréquence propre des oscillations collectives des électrons par rapport aux ions. Nous allons retrouver l'expression :

$$
\omega_p = \sqrt{\frac{ne^2}{\varepsilon_0 m_e}}
$$

où $n$ est la densité volumique des électrons libres.

## 1. Modèle physique

Considérons un plasma constitué :

- d'ions positifs supposés immobiles ;
- d'électrons libres de densité volumique $n$ ;
- d'un ensemble initialement électriquement neutre.

Imaginons que les électrons subissent un petit déplacement collectif $x$ par rapport aux ions. Ce déplacement provoque une séparation des charges et l'apparition d'un champ électrique de rappel.

## 2. Calcul du champ électrique

Prenons une couche plane de plasma de section $S$, suffisamment étendue pour négliger les effets de bord. Lorsque les électrons se déplacent d'une distance $x$, des charges opposées apparaissent sur les deux faces.

La valeur absolue de la charge séparée est :

$$
Q = neSx
$$

La densité surfacique de charge correspondante vaut :

$$
\sigma = \frac{Q}{S} = nex
$$

D'après le théorème de Gauss, la valeur du champ électrique dans la région de recouvrement des charges est :

$$
E = \frac{\sigma}{\varepsilon_0} = \frac{nex}{\varepsilon_0}
$$

En choisissant l'axe $x$ dans le sens du déplacement des électrons, le champ est orienté dans ce même sens, de sorte que la force exercée sur un électron, de charge $-e$, est une force de rappel.

## 3. Équation du mouvement

La force électrique exercée sur un électron est :

$$
F = -eE
$$

La deuxième loi de Newton donne :

$$
m_e\frac{d^2x}{dt^2} = -\frac{ne^2}{\varepsilon_0}x
$$

Soit :

$$
\frac{d^2x}{dt^2} + \frac{ne^2}{\varepsilon_0m_e}x = 0
$$

C'est l'équation différentielle d'un oscillateur harmonique :

$$
\frac{d^2x}{dt^2} + \omega_p^2 x = 0
$$

Par identification, la pulsation plasma est :

$$
\boxed{\omega_p = \sqrt{\frac{ne^2}{\varepsilon_0m_e}}}
$$

La fréquence plasma en hertz est donc :

$$
\boxed{f_p = \frac{1}{2\pi}\sqrt{\frac{ne^2}{\varepsilon_0m_e}}}
$$

## 4. Application numérique

Les constantes physiques sont :

$$
e = 1{,}602\times 10^{-19}\ \mathrm{C}
$$

$$
m_e = 9{,}109\times 10^{-31}\ \mathrm{kg}
$$

$$
\varepsilon_0 = 8{,}854\times 10^{-12}\ \mathrm{F\,m^{-1}}
$$

On obtient, avec $n$ exprimé en $\mathrm{m^{-3}}$ :

$$
\boxed{f_p \simeq 8{,}98\sqrt{n}\ \mathrm{Hz}}
$$

Par exemple, pour :

$$
n = 10^{18}\ \mathrm{m^{-3}}
$$

on trouve :

$$
\boxed{f_p \simeq 8{,}98\ \mathrm{GHz}}
$$

## 5. Interprétation physique

La fréquence plasma caractérise les oscillations collectives des électrons par rapport aux ions.

- Plus la densité électronique $n$ est élevée, plus la fréquence plasma est grande.
- Plus la masse des particules oscillantes est élevée, plus leur fréquence propre est faible.

Cette démonstration repose sur un modèle de plasma froid, homogène, sans collisions et sans champ magnétique extérieur. Elle décrit les oscillations électroniques longitudinales.

Dans ce modèle idéal, une onde électromagnétique transverse de fréquence inférieure à $f_p$ ne peut pas se propager dans le plasma sous la forme d'une onde progressive.

## 6. Pourquoi la force de rappel est-elle proportionnelle au déplacement ?

La force électrique entre deux charges ponctuelles varie comme l'inverse du carré de leur distance. Ici, cependant, on considère une distribution collective de charges et non une paire de particules isolées.

Le déplacement $x$ fait apparaître une densité surfacique de charge $\sigma = nex$. Le théorème de Gauss donne alors un champ électrique proportionnel à cette densité, donc à $x$ :

$$
E = \frac{nex}{\varepsilon_0}
$$

La force sur un électron est donc proportionnelle à $-x$ :

$$
F = -\frac{ne^2}{\varepsilon_0}x
$$

C'est cette proportionnalité qui explique le comportement d'oscillateur harmonique.
