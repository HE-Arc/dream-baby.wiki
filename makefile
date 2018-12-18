all: compile-scss generate

generate:
	pandoc -t revealjs -s -o presentation.html Presentation.md -V revealjs-url=http://lab.hakim.se/reveal-js -V css=slides.css

compile-scss:
	sass ./sass/app.scss ./slides.css

update-npm:
	npm install