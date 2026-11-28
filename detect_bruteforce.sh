#!/bin/bash

LOG_FILE="${1:-sample_auth.log}"


#C'est le nombre maximum d'echec avant alerte. 
SEUIL=5 

if [ ! -f "$LOG_FILE" ]; then 
    echo "Error : Le fichier log est introuvable." 
    exit 1;
fi 

echo "Analyse des echecs de connexion dans $LOG_FILE "
echo "----------------------------------------------"

#grep : Filtrer les lignes / Garder les lignes contenant les élements voulus. 
#awk : Découper en colonnes.
#sort : Permet de trier les lignes par ordre alphabétique ou numérique.
#uniq -c : supprime les doublons et -c permet de compter le nombre de fois que la ligne apparaît. 

#Extraire les IP des échecs
grep "Failed password" "$LOG_FILE" | awk '{print $(NF-3)}' | sort | uniq -c | while read count ip; do
    if [ "$count" -gt "$SEUIL" ]; then
        echo "ALERTE : Attaque probable depuis $ip ($count tentatives échouées)"
    else
        echo "OK $ip : $count tentatives"
    fi
done    


