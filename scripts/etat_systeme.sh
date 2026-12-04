
#!/bin/bash

# Vérifie qu'un seul argument est fourni : le dossier de destination
if [ "$#" -ne 1 ]; then
    echo "Erreur : vous devez fournir un dossier de destination."
    echo "Utilisation : $0 /chemin/du/dossier"
    exit 1
fi

# Récupère le chemin du dossier fourni en argument
DESTINATION="$1"

# Vérifie que le dossier de destination existe
if [ ! -d "$DESTINATION" ]; then
    echo "Erreur : le dossier n'existe pas."
    exit 1
fi

# Vérifie que le dossier est accessible en écriture
if [ ! -w "$DESTINATION" ]; then
    echo "Erreur : le dossier n'est pas accessible en écriture."
    exit 1
fi

# Génère une date au format AAAAMMJJ_HHMMSS
DATE_RAPPORT=$(date +"%Y%m%d_%H%M%S")

# Construit le nom et le chemin du fichier de rapport
FICHIER="$DESTINATION/etat_${DATE_RAPPORT}.txt"

# Regroupe les commandes et redirige leur résultat dans le fichier
# Vérifie également si la création du rapport a échoué
if ! {

    # Affiche le titre du rapport
    echo "======================================"
    echo "          RAPPORT ETAT SYSTEME"
    echo "======================================"
    echo ""

    # Récupère les informations d'identification
    echo "========== IDENTIFICATION =========="
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"
    echo ""

    # Récupère les informations sur le système
    echo "========== SYSTEME =========="
    echo "Version du noyau : $(uname -r)"
    echo "Temps de fonctionnement : $(uptime -p)"
    echo ""

    # Affiche les informations sur les ressources
    echo "========== RESSOURCES =========="
    echo "Espace disque :"
    df -h /
    echo ""
    echo "Mémoire disponible :"
    free -h
    echo ""

    # Affiche les informations réseau
    echo "========== RESEAU =========="
    echo "Adresses IP :"
    ip -brief address
    echo ""
    echo "Passerelle :"
    ip route | grep default
    echo ""
    echo "Serveurs DNS :"
    if [ -r /etc/resolv.conf ]; then
        grep "^nameserver" /etc/resolv.conf
    else
        echo "Informations DNS indisponibles."
    fi
    echo ""

    # Teste la connectivité avec la passerelle, Internet et le DNS
    echo "========== CONNECTIVITE =========="

    # Récupère l'adresse IP de la passerelle par défaut
    PASSERELLE=$(ip route | awk '/^default/ {print $3; exit}')

    # Vérifie si la passerelle répond au ping
    echo "Test passerelle :"
    if [ -n "$PASSERELLE" ] && ping -c 1 -W 2 "$PASSERELLE" >/dev/null 2>&1; then
        echo "PASSERELLE : OK"
    else
        echo "PASSERELLE : ECHEC"
    fi

    # Vérifie si une connexion Internet est disponible
    echo "Test Internet :"
    if ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1; then
        echo "INTERNET : OK"
    else
        echo "INTERNET : ECHEC"
    fi

    # Vérifie si la résolution DNS fonctionne
    echo "Test DNS :"
    if getent hosts example.com >/dev/null 2>&1; then
        echo "DNS : OK"
    else
        echo "DNS : ECHEC"
    fi
    echo ""

    # Affiche les cinq processus qui consomment le plus de mémoire
    echo "========== PROCESSUS =========="
    echo "Les 5 processus les plus consommateurs de mémoire :"
    ps -eo pid,comm,%mem --sort=-%mem | head -n 6
    echo ""

# Enregistre toutes les informations dans le fichier de rapport
} > "$FICHIER"; then
    echo "Erreur : impossible de créer le rapport."
    exit 1
fi

# Affiche le chemin du rapport créé
echo "Rapport créé : $FICHIER"

# Termine le script avec un code de réussite
exit 0

