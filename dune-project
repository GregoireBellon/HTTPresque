(lang dune 3.21)

(name httpresque)

(generate_opam_files true)

(source
(github GregoireBellon/HTTPresque))
(authors "Grégoire Bellon <gregoire.bellon@outlook.fr>")
(license Apache-2.0)
(package
 (name httpresque)
 (synopsis "Presque an HTTP server")
 (description "A toy project following the codecrafter HTTP server tracks.")
 (depends
        (ocaml (>= 5.5.0))
        (alcotest :with-test)
        (utop :with-dev-setup)
        (ocp-indent :with-dev-setup)
        (ocamlformat :with-dev-setup)
        (ocaml-lsp-server :with-dev-setup)))
