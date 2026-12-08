# This file describes your repository contents.
# It should return a set of nix derivations
# and optionally the special attributes `lib`, `overlays`,
# `nixosModules`, `homeModules`, `darwinModules` and `flakeModules`.
# It should NOT import <nixpkgs>. Instead, you should take pkgs as an argument.
# Having pkgs default to <nixpkgs> is fine though, and it lets you use short
# commands such as:
#     nix-build -A mypackage

{ pkgs ? import <nixpkgs> { } }:

{
  # The `lib`, `overlays`, `nixosModules`, `homeModules`,
  # `darwinModules` and `flakeModules` names are special
  lib = import ./lib { inherit pkgs; }; # functions
  nixosModules = import ./nixos-modules; # NixOS modules
  # homeModules = { }; # Home Manager modules
  # darwinModules = { }; # nix-darwin modules
  # flakeModules = { }; # flake-parts modules
  overlays = import ./overlays; # nixpkgs overlays

  lightpanda = pkgs.callPackage ./pkgs/lightpanda { };
  pi-core-skill-tool = pkgs.callPackage ./pkgs/pi-core-skill-tool { };
  pi-diff-review = pkgs.callPackage ./pkgs/pi-diff-review { };
  pi-ponytail = pkgs.callPackage ./pkgs/pi-ponytail { };
  pi-self-compact = pkgs.callPackage ./pkgs/pi-self-compact { };
  pi-session = pkgs.callPackage ./pkgs/pi-session { };
  pi-web-access = pkgs.callPackage ./pkgs/pi-web-access { };
}
