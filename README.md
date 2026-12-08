# TP – Gestion d’un relevé bancaire avec XML, DTD, XML Schema et XSLT

## 1. Présentation du projet

Ce projet a été réalisé dans le cadre du TP de **Technologie XML et Web Services**, au sein du Master 1 – Ingénierie Informatique, spécialité **Big Data et Cloud Computing (II-BDCC)**, à l’ENSET Mohammedia – Université Hassan II de Casablanca.

Il porte sur la représentation et l'exploitation d'un relevé bancaire à l'aide des technologies XML.

Le travail consiste à décrire la structure des données bancaires à travers une DTD et un schéma XML (XSD), puis à exploiter les informations du document XML à l'aide de transformations XSLT afin de produire deux rapports HTML : un relevé complet et un relevé contenant uniquement les opérations de crédit.

## 2. Objectifs du TP

Les objectifs de ce travail sont les suivants :

- Étudier la structure d'un document XML représentant un relevé bancaire.
- Définir la structure du document à l'aide d'une DTD.
- Concevoir un schéma XML (XSD) pour décrire les éléments, les attributs et leurs types de données.
- Utiliser des documents XML associés aux définitions DTD et XSD.
- Réaliser une transformation XSLT pour générer un rapport HTML présentant l'ensemble des informations du relevé.
- Exploiter les données XML pour calculer les totaux des opérations de crédit et de débit.
- Réaliser une deuxième transformation XSLT pour afficher uniquement les opérations de crédit.

## 3. Structure des données du relevé bancaire

Le document XML représente un relevé bancaire composé des informations suivantes :

| Élément / Attribut | Description |
|---|---|
| `releve` | Élément racine du document. |
| `RIB` | Identifiant du compte bancaire. |
| `dateReleve` | Date d'établissement du relevé. |
| `solde` | Solde indiqué dans les données du relevé. |
| `operations` | Conteneur des opérations bancaires. |
| `dateDebut` | Date de début de la période des opérations. |
| `dateFin` | Date de fin de la période des opérations. |
| `operation` | Représente une opération bancaire. |
| `type` | Nature de l'opération : `CREDIT` ou `DEBIT`. |
| `date` | Date de l'opération. |
| `montant` | Montant de l'opération. |
| `description` | Description de l'opération. |

### Données utilisées

Le relevé contient quatre opérations bancaires réparties comme suit :

| Date | Type | Montant | Description |
|---|---|---:|---|
| 2021-01-01 | CREDIT | 9 000 | Versement en espèces |
| 2021-01-11 | DEBIT | 3 400 | Chèque guichet |
| 2021-01-15 | DEBIT | 120 | Prélèvement assurance |
| 2021-01-25 | CREDIT | 70 000 | Virement bancaire |

**Période des opérations :** du 01/01/2021 au 30/01/2021.

**Date du relevé :** 10/11/2021.

## 4. Organisation des fichiers

Le projet est organisé autour des documents XML, des fichiers de définition DTD et XSD, des feuilles de transformation XSLT et des captures d'écran des résultats.

| Fichier / Dossier | Description |
|---|---|
| `releve-dtd.xml` | Document XML associé à la DTD. |
| `releve.dtd` | DTD définissant la structure du relevé bancaire. |
| `releve-xsd.xml` | Document XML associé au schéma XSD. |
| `releve.xsd` | Schéma XML définissant la structure et les types de données. |
| `releve-complet.xsl` | Feuille XSLT produisant le rapport HTML complet. |
| `releve-credits.xsl` | Feuille XSLT produisant le rapport HTML des opérations de crédit uniquement. |
| `captures/` | Dossier contenant les captures d'écran des résultats HTML et de la conception du schéma XSD. |

## 5. Définition de la structure avec DTD

Le fichier `releve.dtd` décrit la structure du document XML du relevé bancaire.

Il définit notamment :

- L'ordre des éléments constituant le relevé.
- Les éléments `dateReleve`, `solde` et `operations`.
- La structure des opérations bancaires.
- Les attributs nécessaires à la description du compte, de la période et des opérations.
- Les valeurs autorisées pour l'attribut `type` : `CREDIT` et `DEBIT`.

Le document `releve-dtd.xml` contient les données du relevé et est associé à cette DTD.

## 6. Conception du schéma XML (XSD)

Le fichier `releve.xsd` permet de décrire plus précisément la structure du document XML et les types de données utilisés.

Le schéma comprend notamment :

- Un type simple `RIBType` destiné à encadrer le format du RIB.
- Un type simple `TypeOperation` limitant les valeurs à `CREDIT` et `DEBIT`.
- Des éléments typés pour les dates et les montants.
- Une structure organisée autour des éléments `releve`, `operations` et `operation`.
- Des attributs définissant les informations nécessaires à chaque niveau du document.

Le document `releve-xsd.xml` est associé à ce schéma.

### Représentation graphique du schéma XSD

Les deux captures suivantes présentent les différentes parties de la conception du schéma XML dans Oxygen XML Editor.

**Première partie du schéma :**

![Première partie de la conception du schéma XSD](captures/schema-xsd-partie-1.png)

**Deuxième partie du schéma :**

![Deuxième partie de la conception du schéma XSD](captures/schema-xsd-partie-2.png)

## 7. Transformation XSLT vers HTML – Relevé complet

Le fichier `releve-complet.xsl` permet de transformer le document XML en un rapport HTML présentant l'ensemble des informations du relevé bancaire.

Le rapport généré affiche :

- Les informations générales du compte bancaire.
- La date du relevé et le solde.
- La période concernée par les opérations.
- La liste complète des opérations de crédit et de débit.
- Le total des montants des opérations de crédit.
- Le total des montants des opérations de débit.

### Résultat de la transformation – Rapport complet

![Résultat HTML du relevé bancaire complet](captures/resultat-releve-complet.png)

## 8. Transformation XSLT vers HTML – Opérations de crédit

Le fichier `releve-credits.xsl` réalise une deuxième transformation du document XML.

Contrairement au rapport précédent, cette transformation sélectionne uniquement les opérations dont le type est `CREDIT`.

Le rapport HTML obtenu présente :

- Les informations principales du relevé bancaire.
- Les opérations de crédit uniquement.
- Le nombre d'opérations de crédit.
- Le montant total des opérations de crédit.

### Résultat de la transformation – Opérations de crédit

![Résultat HTML des opérations de crédit uniquement](captures/resultat-releve-credits.png)

## 9. Synthèse des résultats

Les transformations XSLT permettent d'obtenir les résultats suivants à partir des quatre opérations présentes dans le document XML :

| Indicateur | Résultat |
|---|---:|
| Nombre total d'opérations | 4 |
| Nombre d'opérations CREDIT | 2 |
| Nombre d'opérations DEBIT | 2 |
| Total des crédits | 79 000,00 |
| Total des débits | 3 520,00 |

Le solde de **14 500** est conservé tel qu'il figure dans les données du relevé. Les totaux des crédits et des débits sont présentés séparément.

## 10. Outils et technologies utilisés

- **Oxygen XML Editor** : création et manipulation des documents XML, DTD et XSD, ainsi que la conception graphique du schéma XML.
- **XML** : représentation structurée des données du relevé bancaire.
- **DTD** : définition de la structure du document XML.
- **XML Schema (XSD)** : définition des types de données et des contraintes structurelles.
- **XSLT** : transformation des données XML en documents HTML.
- **HTML** : présentation des résultats sous forme de rapports.

## 11. Conclusion

Ce TP a permis de mettre en pratique plusieurs technologies fondamentales de l'écosystème XML à travers un exemple concret de relevé bancaire.

La définition de la structure avec DTD et XSD, ainsi que l'exploitation des données par XSLT, ont permis de produire deux présentations complémentaires : un rapport bancaire complet et un rapport limité aux opérations de crédit.

Ce travail illustre ainsi le rôle de XML dans la structuration des données et celui de XSLT dans leur transformation et leur présentation.
