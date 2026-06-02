{
  description = "Telematics filtering demo — Python environment with Jupyter + RISE";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        pythonEnv = pkgs.python3.withPackages (ps: with ps; [
          # Core scientific stack
          numpy
          matplotlib
          scipy
          scikit-learn

          # Jupyter + presentation
          jupyter
          ipykernel
          ipywidgets
          nbformat
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          packages = [ pythonEnv ];

          shellHook = ''
            # RISE is not packaged in nixpkgs; install into user site-packages once
            python -m pip install rise --user -q
            echo "Python env ready. Run: jupyter notebook demo.ipynb"
          '';
        };
      });
}
