{
  description = "advent of code 26";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };
  outputs = { self, nixpkgs }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
      perlEnv = pkgs.perl.withPackages (p: [
        p.ListMoreUtils
        p.Graph
        p.SetScalar
        p.MathPrimeUtil
        p.DataPrinter
        p.DevelNYTProf
        p.PerlTidy
        p.PLS
      ]);
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [
          perlEnv
          pkgs.aoc-cli
          pkgs.perl
        ];
      };
    };
}
