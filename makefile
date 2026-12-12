all: README.md

# README.md is always regenerated so the date and time are up to date.
# It must never be edited by hand.
README.md:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Make was run on: $$(date)" >> README.md
	echo "" >> README.md
	echo "Lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md

.PHONY: all clean README.md
