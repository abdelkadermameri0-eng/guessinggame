.PHONY: all README.md

all: README.md

README.md:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Date et heure d'execution de make : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes de code dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md
