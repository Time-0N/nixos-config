{ pkgs }:

pkgs.stdenvNoCC.mkDerivation {
  pname = "dotmatrix-font";
  version = "2.000";

  src = pkgs.fetchFromGitHub {
    owner = "Gissio";
    repo = "font_DotMatrix";
    rev = "2.000";
    hash = "sha256-7h1P0shLpD4Dn6PAGgCUQFv+rrcQGbjI37vu+/1PqTQ=";
  };

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 fonts/otf/DotMatrix{Code,Mono}-*.otf \
      -t $out/share/fonts/opentype
    runHook postInstall
  '';
}
