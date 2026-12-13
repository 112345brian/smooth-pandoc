// expect: needs the citeforge package
#import "@preview/smooth-pandoc:0.1.0": *
#set cite(style: path("/tests/styles/apsa.csl"))
#pc[=@doe99, p. 3]
#bibliography(path("/tests/refs.bib"))
