{
  description = "NixOS config (sway)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable"; # sengaja tanpa follows
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs"; # penting, biar pakai nixpkgs yang sama
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      noctalia,
      ...
    }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/thinkpad/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.sharedModules = [ noctalia.homeModules.default ];
            home-manager.users.adiarif = import ./home.nix;
          }
          # opencode dari unstable (cuma tool ini)
          {
            environment.systemPackages = [
              nixpkgs-unstable.legacyPackages.x86_64-linux.opencode
            ];
          }
        ];
      };
    };
}
