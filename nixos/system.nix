{
  adminPublicKeys,
  constants,
  inputs,
  secretsPath,
}:
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = {
    inherit
      adminPublicKeys
      constants
      inputs
      secretsPath
      ;
  };

  modules = [
    inputs.agenix.nixosModules.default
    ./configuration.nix
  ];
}
