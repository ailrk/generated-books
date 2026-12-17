{
  description = "Generated books: shared LaTeX build environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/48652e9d5aea46e555b3df87354280d4f29cd3a3";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAll = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # Union of the TeX packages every book needs.
      tex = pkgs: pkgs.texliveMedium.withPackages (ps: with ps; [
        latexmk
        newpx
        newtx
        txfonts
        pxfonts
        tex-gyre
        fontaxes
        kastrup
        tcolorbox
        environ
        tikzfill
        pdfcol
        pgfplots
        titlesec
        enumitem
        csquotes
        epigraph
        nextpage
        cleveref
        booktabs
        microtype
        fancyhdr
        sourcesanspro
        inconsolata
        upquote
        xcolor
        hyperref
        caption
        float
        listings
        listingsutf8
        pdftexcmds
        infwarerr
        oberdiek
        mdframed
        zref
        needspace
        mathpartir
        stmaryrd
        bussproofs
        siunitx
        mathtools
        amsfonts
      ]);

      # Project directory -> package name.
      projects = {
        computer-book = "computer-book";
        distributed-system-book = "distsys-book";
        llmbook = "llm-book";
        pl-book = "pl-book";
        linalg-book = "linalg-book";
        type-systems-book = "type-systems-book";
        physics-book = "physics-book";
        analysis-book = "analysis-book";
        ml-book = "ml-book";
      };

      mkBook = pkgs: dir: pname: pkgs.stdenvNoCC.mkDerivation {
        inherit pname;
        version = "0.1";
        src = nixpkgs.lib.cleanSourceWith {
          src = ./${dir};
          filter = path: type:
            let base = baseNameOf path; in
            !(base == "result" || base == "pdf"
              || base == "main.pdf"
              || builtins.elem (nixpkgs.lib.last (nixpkgs.lib.splitString "." base))
                   [ "aux" "log" "out" "toc" "fls" "fdb_latexmk" ]);
        };
        nativeBuildInputs = [ (tex pkgs) pkgs.gnumake ];
        buildPhase = ''
          export HOME=$TMPDIR
          make all
        '';
        installPhase = ''
          mkdir -p $out
          for b in book1 book2 book3 book4; do cp $b/main.pdf $out/$b.pdf; done
        '';
      };
    in
    {
      devShells = forAll (pkgs: {
        default = pkgs.mkShell {
          packages = [ (tex pkgs) pkgs.gnumake pkgs.poppler-utils ];
        };
      });

      packages = forAll (pkgs:
        let
          books = nixpkgs.lib.mapAttrs' (dir: pname:
            nixpkgs.lib.nameValuePair pname (mkBook pkgs dir pname)) projects;
        in
        books // {
          # All books, one subdirectory per project.
          default = pkgs.runCommand "generated-books" { } (''
            mkdir -p $out
          '' + nixpkgs.lib.concatStrings (nixpkgs.lib.mapAttrsToList (dir: pname: ''
            ln -s ${books.${pname}} $out/${dir}
          '') projects));
        });
    };
}
