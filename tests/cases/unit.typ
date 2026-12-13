#import "/src/parse.typ": parse, parse-supplement
#import "/src/locator.typ": format-locator, is-numeric, parse-locator

#let one(s) = parse(s).items.first()
#let check(s, ..fields) = {
  let item = one(s)
  for (name, value) in fields.named() {
    assert.eq(item.at(name), value, message: s + " -> " + name + ": " + repr(item.at(name)))
  }
}

// Locators, labels, prefix and suffix, as in the Pandoc manual.
#check("[see @doe99, pp. 33-35 and *passim*]", key: "doe99", prefix: "see", locator: "33-35", label: "page", suffix: " and *passim*")
#check("[@smith04, chap. 1]", label: "chapter", locator: "1", suffix: none)
#check("[@smith{ii, A, D-Z}, with a suffix]", locator: "ii, A, D-Z", label: none, suffix: ", with a suffix")
#check("[@smith, {pp. iv, vi-xi, (xv)-(xvii)} with suffix here]", label: "page", locator: "iv, vi-xi, (xv)-(xvii)", suffix: " with suffix here")
#check("[@smith{}, 99 years later]", locator: none, suffix: ", 99 years later")
#check("[@a, 33, 35-37, and passim]", label: "page", locator: "33, 35-37", suffix: ", and passim")
#check("[@a p. 3]", locator: "3")
#check("[@a, ii]", locator: none, suffix: ", ii")
#check("[@a, § 4]", label: "section", locator: "4")
#check("[@a, p. 3.]", locator: "3", suffix: ".")
#check("[-@smith04]", suppress-author: true)
#check("[=@smith04, p. 2]", locator-only: true)

// Keys with punctuation.
#check("[@Foo_bar.baz.]", key: "Foo_bar.baz", suffix: ".")
#check("[@{Foo_bar.baz.}]", key: "Foo_bar.baz.")
#check("[@Foo_bar--baz]", key: "Foo_bar")
#check("[@{https://example.com/bib?name=foobar&date=2000}, p.  33]", key: "https://example.com/bib?name=foobar&date=2000", locator: "33")

// Markup input, where Typst has already made references.
#assert.eq(one([see @DBLP:books/x-1, p. 7]).key, "DBLP:books/x-1")
#assert.eq(one([@{Foo_bar.baz.}]).key, "Foo_bar.baz.")

// Several works, a semicolon in a suffix, and author-in-text.
#assert.eq(parse("[@a; @b; also @c]").items.map(i => i.key), ("a", "b", "c"))
#assert.eq(parse("[@a, p. 1, one; two]").items.len(), 1)
#assert.eq(parse("@a").in-text, true)
#assert.eq(parse("@a [p. 33; also @b]").items.map(i => (i.key, i.locator)), (("a", "33"), ("b", none)))

// CSL page-range formats (checked against Pandoc 3.12.1).
#let ranges = ("3-10", "71-72", "100-104", "101-108", "321-328", "1496-1504", "1234-1239", "11564-11568")
#for (format, expected) in (
  "expanded": "3–10 71–72 100–104 101–108 321–328 1496–1504 1234–1239 11564–11568",
  "minimal": "3–10 71–2 100–4 101–8 321–8 1496–504 1234–9 11564–8",
  "minimal-two": "3–10 71–72 100–04 101–08 321–28 1496–504 1234–39 11564–68",
  "chicago": "3–10 71–72 100–104 101–8 321–28 1496–1504 1234–39 11564–68",
  "chicago-16": "3–10 71–72 100–104 101–8 321–28 1496–504 1234–39 11564–68",
) {
  assert.eq(ranges.map(r => format-locator(r, format)).join(" "), expected, message: format)
}
#assert.eq(format-locator("319--320", none), "319–320")
#assert.eq(format-locator("iv, vi-xi", none), "iv, vi–xi")
#assert(is-numeric("3, 5-7"))
#assert(not is-numeric("iv"))

// The brackets of a native `@key[...]`.
#let native(s) = parse-supplement("a", s)
#assert.eq(native("emphasis added"), none)
#assert.eq(native([emphasis added]), none)
#assert.eq(native("p. 3").items.first().locator, "3")
#assert.eq(native([319--320]).items.first().locator, "319–320")
#assert.eq(native("see @, p. 3").items.first().prefix, "see")
#assert.eq(native("-@").items.first().suppress-author, true)
#assert.eq(native("=@, p. 3").items.first().locator-only, true)
#assert.eq(native("p:p. 3").form, "p")
#assert.eq(native("; @b").items.map(i => i.key), ("a", "b"))
#assert.eq(native([p. 3; also @b[chap. 1]]).items.map(i => (i.key, i.label)), (("a", "page"), ("b", "chapter")))
#assert.eq(native("p. 3; emphasis added").items.len(), 1)

// `{}` ends the locator before it starts, so the rest is free text.
#assert.eq(native("{}, p. 3 and 5").items.first().suffix, ", p. 3 and 5")
#assert.eq(native("{x} and more") != none, true)
#assert.eq(native("emphasis added"), none)
