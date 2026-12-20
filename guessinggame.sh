#!/bin/bash
# guessinggame.sh - Devinez le nombre de fichiers du répertoire actuel

# Fonction : compte les fichiers du répertoire actuel
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

# Boucle : continue jusqu'à la bonne réponse
while [[ $guess -ne $nb_files ]]
do
    read -p "Entrez votre réponse : " input

    # Instruction if
    if [[ ! $input =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
    elif [[ $input -lt $nb_files ]]
    then
        guess=$input
        echo "Trop bas ! Essayez encore."
    elif [[ $input -gt $nb_files ]]
    then
        guess=$input
        echo "Trop haut ! Essayez encore."
    else
        guess=$input
        echo "Félicitations ! Il y a bien $nb_files fichiers."
    fi
done
