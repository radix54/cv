# Curriculum Vitae
This is my curriculum vitae repository.

# Building
Build the English version with:

```sh
make
```

Select a language explicitly with `CV_LANG`:

```sh
make CV_LANG=it
```

The `make en` and `make it` targets are equivalent convenience aliases.

Build both languages at once, as `cv_en.pdf` and `cv_it.pdf`:

```sh
make both
```

Contact details live in `info/contacts/`, the text of each language in
`data/en/` and `data/it/`, and the section order in `master.tex`.

# Authors
- @radix54 Lorenzo Radice
