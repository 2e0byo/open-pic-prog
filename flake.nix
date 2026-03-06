{
  # See
  # http://openprog.altervista.org/
  description = "Packaging for the Open Programmer.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    system = "x86_64-linux";
    pkgs = import nixpkgs {inherit system;};
    op = pkgs.callPackage ./. {};
  in {
    packages.${system} = {
      inherit op;
      default = op;
    };
  };
}
