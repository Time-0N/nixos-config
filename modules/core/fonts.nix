{ pkgs, ... }:

let
  dotmatrix-font = import ../../lib/dotmatrix-font.nix { inherit pkgs; };
in
{
  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.code-new-roman
      nerd-fonts.geist-mono
      open-sans
      overpass
      dotmatrix-font
    ];
    fontconfig.enable = true;
  };
}
