{ stdenv, pkg-config, gtk4 }:

stdenv.mkDerivation {
  pname = "akvice";
  version = "0.1.0";
  src = ./.;

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ gtk4 ];

  installPhase = ''
    runHook preInstall
    install -Dm755 akvice "$out/bin/akvice"
    runHook postInstall
  '';
}
