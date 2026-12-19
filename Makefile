.PHONY: serve serve-future build theme

serve:
	hugo server -D

serve-future:
	hugo server -D -F

# Same as the GitHub Pages workflow: drafts excluded.
build:
	hugo --minify

theme:
	git submodule update --init
