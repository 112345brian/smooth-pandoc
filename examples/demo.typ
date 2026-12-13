// With smooth-pandoc installed as a local package:
// typst compile --root . examples/demo.typ
#import "@preview/smooth-pandoc:0.1.0": *
#show: smooth-pandoc
#set bibliography(style: path("/tests/styles/apsa.csl"))

@doe99[p. 319-320] | @doe99[see @, p. 3] | @doe99[-@, p. 3] | @doe99[p:p. 33] |
@doe99[p. 3; also @smith2004, chap. 1]

#bibliography(path("/tests/refs.bib"))
