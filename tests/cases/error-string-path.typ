// expect: cannot open the relative file name
#import "@preview/smooth-pandoc:0.1.0": *
#set cite(style: "../styles/apsa.csl")
#pc[-@doe99]
#bibliography(path("/tests/refs.bib"))
