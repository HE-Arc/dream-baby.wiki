all: generate

generate:
	pandoc -t revealjs -s -o presentation.html Presentation.md -V revealjs-url=http://lab.hakim.se/reveal-js -V css=slides.css

compile-scss:
	npm run dev

update-npm:
	npm install