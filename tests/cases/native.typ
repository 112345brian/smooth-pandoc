// Native `@key[...]` and `#cite`, extended by the show rule.
#import "@preview/smooth-pandoc:0.1.0": *
#set page(width: 40cm, height: auto)
#show: smooth-pandoc
#set bibliography(style: path("/tests/styles/" + sys.inputs.at("style", default: "apsa") + ".csl"))

locator: @doe99[p. 319-320] | @smith2004[chap. 2] | @doe99[319--320] | #cite(<doe99>, supplement: [p. 3])

suffix: @doe99[p. 3, emphasis added] | @doe99[emphasis added] | @doe99[p. 3, and _passim_]

prefix: @doe99[see @, p. 3] | @doe99[see @]

suppress: @doe99[-@] | @doe99[-@, p. 3]

several: @doe99[p. 3; also @smith2004, chap. 1] | @doe99[see @, p. 3; @smith2004[p. 4]] | @doe99[; @smith2004]

in text: @doe99[p:] | @doe99[p:p. 33] | @doe99[p:p. 33; also @smith2004] | #cite(<doe99>, form: "prose", supplement: [p. 33])

native merging: @doe99 @smith2004 | @doe99[p. 3] @smith2004 | @smith2004 @doe99[p. 3]

untouched: @doe99 | #cite(<doe99>, form: "author") | #cite(<doe99>, form: "year")

footnote: text.#footnote[Explicit @doe99[p. 3] and @doe99[p:p. 4] here.]

#bibliography(path("/tests/refs.bib"))
