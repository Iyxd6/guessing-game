.PHONY: all clean

all: README.md

README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Project Description" >> README.md
	echo "This project is a Bash shell game where the user tries to guess the number of files in the current directory." >> README.md
	echo "" >> README.md
	echo "## Make Execution Time" >> README.md
	echo "Make was run on: $(shell date)" >> README.md
	echo "" >> README.md
	echo "## Lines of Code" >> README.md
	echo "The guessinggame.sh script contains $(shell wc -l < guessinggame.sh | tr -d ' ') lines of code." >> README.md
	echo "" >> README.md
	echo "## How to Play" >> README.md
	echo "Run the game with: \`bash guessinggame.sh\`" >> README.md

clean:
	rm -f README.md
