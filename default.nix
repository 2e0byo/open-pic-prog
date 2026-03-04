{
  stdenv,
  fetchurl,
  pkgs,
}:
stdenv.mkDerivation {
  name = "Open Programmer";
  description = "An open source USB programmer for PIC micros, ATMEL micros, I2C-SPI-MicroWire-OneWire-UNIO serial memories, generic I2C/SPI devices";
  src = fetchurl {
    url = "https://master.dl.sourceforge.net/project/openprogrammer/OP/op_0.12.4.tar.gz";
    hash = "sha256-uM4ANiWXXSRNCFL9007rer2aG1Sq40olgHMiAz+6OF4=";
  };
  version = "v0.12.4";
  buildInputs = with pkgs; [
    gnumake
    gcc
  ];
  installPhase = ''
    mkdir -p $out/bin
    install -m 0755 op $out/bin;
  '';

}
