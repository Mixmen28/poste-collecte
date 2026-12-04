# Projet Poste-Collecte

## 1. Présentation du projet

Le projet **Poste-Collecte** consiste à créer un script Bash permettant de collecter automatiquement des informations sur l'état d'un système Linux, notamment sur un Raspberry Pi.

Le script génère un rapport au format texte contenant différentes informations sur le système, ses ressources, son réseau et sa connectivité.

## 2. Objectifs

- Automatiser la collecte des informations système.
- Vérifier l'état des ressources de la machine.
- Contrôler la connectivité réseau.
- Identifier les processus les plus consommateurs de mémoire.
- Générer un rapport daté et facile à consulter.

## 3. Arborescence du projet

```text
poste-collecte/
├── README.md
├── .gitignore
├── scripts/
│   └── etat_systeme.sh
└── docs/
    ├── installation.md
    └── reseau.md
```

## 4. Fonctionnalités

Le script `etat_systeme.sh` collecte les informations suivantes :

### Identification
- Nom de l'hôte
- Nom de l'utilisateur
- Date et heure
- Architecture du processeur

### Informations système
- Version du noyau Linux
- Temps de fonctionnement

### Ressources
- Espace disque disponible
- Mémoire utilisée et disponible

### Réseau
- Adresses IP
- Passerelle par défaut
- Serveurs DNS

### Connectivité
- Test de la passerelle
- Test de connexion Internet
- Test de résolution DNS

### Processus
- Affichage des cinq processus les plus consommateurs de mémoire

## 5. Installation

Récupérer le projet avec Git :

```bash
git clone git@github.com:Mixmen28/poste-collecte.git
```

Accéder au dossier :

```bash
cd poste-collecte
```

Rendre le script exécutable :

```bash
chmod +x scripts/etat_systeme.sh
```

## 6. Utilisation

Le script nécessite un dossier de destination en argument.

Exemple :

```bash
mkdir -p rapports
./scripts/etat_systeme.sh rapports
```

Un fichier de rapport est alors créé dans le dossier indiqué.

Exemple de nom de fichier :

```text
etat_20261204_145700.txt
```

Le script affiche ensuite le chemin du rapport créé.

## 7. Gestion des erreurs

Le script vérifie plusieurs conditions avant de commencer :

- Un argument doit être fourni.
- Le dossier de destination doit exister.
- Le dossier doit être accessible en écriture.

En cas d'erreur, un message explicatif est affiché et le script retourne un code de sortie différent de zéro.

## 8. Technologies utilisées

- **Linux** : système d'exploitation cible.
- **Bash** : langage de programmation du script.
- **Git** : gestion des versions.
- **GitHub** : hébergement du dépôt.
- **SSH** : connexion distante au Raspberry Pi.

## 9. Auteur

Projet réalisé dans le cadre du BTS CIEL.

Dépôt GitHub : https://github.com/Mixmen28/poste-collecte
