(lang dune 3.20)

(name bonsai_demo)

(generate_opam_files true)

(source
 (github username/reponame))

(authors "Lukas Buchli <lukas.buchli@ost.ch>")

(maintainers "Maintainer Name <maintainer@example.com>")

(license LICENSE)

(documentation https://url/to/documentation)

(package
 (name bonsai_demo)
 (synopsis "A short synopsis")
 (description "A longer description")
 (depends ocaml core bonsai bonsai_web ppx_jane js_of_ocaml-ppx ppx_css ppx_demo)
 (allow_empty)
 (tags
  ("add topics" "to describe" your project)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
