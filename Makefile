all: README.md

README.md: guessinggame.sh Makefile
	@{ \
	  echo "# Guessing Game Project"; \
	  echo ""; \
	  echo "Date and time make was executed: $$(date '+%Y-%m-%d %H:%M:%S %Z')"; \
	  echo ""; \
	  echo "Number of lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')"; \
	} > README.md

.PHONY: all README.md clean
clean:
	rm -f README.md
