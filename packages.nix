{ pkgs, inputs, lib, ... }:

{
  home.packages = lib.concatLists [
    (import ./packages/system.nix { inherit pkgs inputs; })
    (import ./packages/development.nix { inherit pkgs inputs; })
    (import ./packages/applications.nix { inherit pkgs inputs; })
    (import ./packages/security.nix { inherit pkgs inputs; })
    (import ./packages/desktop.nix { inherit pkgs inputs; })
  ];
}
