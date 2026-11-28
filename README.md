#SSH Brute-Force Detector

Un script Bash simple que j'ai codé pour repérer les attaques par force brute sur un serveur Linux avant qu'un attaquant ne finisse par trouver le bon mot de passe.

## À quoi ça sert ?
Quand un serveur est accessible en ligne, des robots tentent en permanence de deviner les identifiants SSH en testant des centaines de mots de passe à la suite. Si l'un d'eux réussit, il prend le contrôle de la machine (vol de données, ransomware, etc.).

Ce script fonctionne un peu comme une version simplifiée de **Fail2ban** : il analyse le journal de connexions (`auth.log`) et signale immédiatement les adresses IP qui font trop d'erreurs de mot de passe, afin de pouvoir les bloquer à temps.

##Comment il fonctionne ?
Le script lit un fichier de logs et enchaîne quatre outils Linux de base :
1. grep : ne garde que les lignes où le mot de passe a échoué (`Failed password`).
2. awk : extrait l'adresse IP de l'ordinateur qui a tenté de se connecter.
3. sort et uniq -c : regroupe les IP identiques et compte le nombre d'échecs pour chacune.
4. Une alerte : si une IP dépasse 5 tentatives, le script la signale comme suspecte.

##Comment le tester ?
J'ai mis un fichier d'exemple "sample_auth.log" qui simule à la fois des connexions normales et des tentatives d'attaque pour tester le script.

1. **Cloner le dépôt :**
   ```bash
   git clone [https://github.com/AETHAN-lab/ssh-bruteforce-detector.git](https://github.com/AETHAN-lab/ssh-bruteforce-detector.git)
   cd ssh-bruteforce-detector