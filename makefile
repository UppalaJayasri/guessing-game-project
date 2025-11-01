# Target to produce the README.md file
README.md:
	@echo "# The File Guessing Game Project" > README.md
	@echo "" >> README.md
	@echo "---" >> README.md
	@echo "This project features a Bash script (\`guessinggame.sh\`) that tests the user's ability to guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Build Details" >> README.md
	@echo "" >> README.md
	@echo "* **Date and Time of Make Run:**" >> README.md
	@echo "    "$$($(shell date)) >> README.md
	@echo "* **Lines of Code in \`guessinggame.sh\`:**" >> README.md
	@echo "    $$(wc -l < guessinggame.sh | xargs) lines" >> README.md

# Clean target to remove generated files
clean:
	rm -f README.md