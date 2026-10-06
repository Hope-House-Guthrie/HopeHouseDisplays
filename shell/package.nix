{
  constants,
  inputs,
  pkgs,
  stdenv,
  ...
}:
let
  system = stdenv.hostPlatform.system;
  agenix = inputs.agenix.packages.${system}.agenix;
  nixosConfigurationPrefix = "h3-display";

  update-host =
    name:
    pkgs.writeShellScriptBin "update-${name}" ''
      set -e
      ${pkgs.nixos-rebuild}/bin/nixos-rebuild switch \
        --flake .#${nixosConfigurationPrefix}-${name} \
        --sudo \
        --target-host admin@${constants.${name}.network.lan.address}
    '';
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    age
    agenix
    nixd
    nixfmt
    starship
    (update-host "common")
    (update-host "kitchen")
  ];

  shellHook = ''
    eval "$(starship init bash)"
  '';
}
