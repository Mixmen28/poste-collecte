
#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Erreur : vous devez fournir un dossier de destination."
    echo "Utilisation : $0 /chemin/du/dossier"
    exit 1
fi

DESTINATION="$1"

if [ ! -d "$DESTINATION" ]; then
    echo "Erreur : le dossier n'existe pas."
    exit 1
fi

if [ ! -w "$DESTINATION" ]; then
    echo "Erreur : le dossier n'est pas accessible en écriture."
    exit 1
fi

DATE_RAPPORT=$(date +"%Y%m%d_%H%M%S")
FICHIER="$DESTINATION/etat_${DATE_RAPPORT}.txt"

if ! {
    echo "======================================"
    echo "          RAPPORT ETAT SYSTEME"
    echo "======================================"
    echo ""

    echo "========== IDENTIFICATION =========="
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : $(whoami)"
    echo "Date : $(date)"
    echo "Architecture : $(uname -m)"
    echo ""

    echo "========== SYSTEME =========="
    echo "Version du noyau : $(uname -r)"
    echo "Temps de fonctionnement : $(uptime -p)"
    echo ""

    echo "========== RESSOURCES =========="
    echo "Espace disque :"
    df -h /
    echo ""
    echo "Mémoire disponible :"
    free -h
    echo ""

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

    echo "========== CONNECTIVITE =========="

    PASSERELLE=$(ip route | awk '/^default/ {print $3; exit}')

    echo "Test passerelle :"
    if [ -n "$PASSERELLE" ] && ping -c 1 -W 2 "$PASSERELLE" >/dev/null 2>&1; then
        echo "PASSERELLE : OK"
    else
        echo "PASSERELLE : ECHEC"
    fi

    echo "Test Internet :"
    if ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1; then
        echo "INTERNET : OK"
    else
        echo "INTERNET : ECHEC"
    fi

    echo "Test DNS :"
    if getent hosts example.com >/dev/null 2>&1; then
        echo "DNS : OK"
    else
        echo "DNS : ECHEC"
    fi
    echo ""

    echo "========== PROCESSUS =========="
    echo "Les 5 processus les plus consommateurs de mémoire :"
    ps -eo pid,comm,%mem --sort=-%mem | head -n 6
    echo ""

} > "$FICHIER"; then
    echo "Erreur : impossible de créer le rapport."
    exit 1
fi

echo "Rapport créé : $FICHIER"

exit 0
