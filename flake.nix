{
   description = "A Transactical NixOS flake";
   inputs.nixpkgs.url = "github:galtys/nixpkgs/nixos-24.05";
   
   outputs = {self,nixpkgs}@inputs : {
    nixosConfigurations.pjb-backup = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        # Import the previous configuration.nix we used,
        # so the old configuration file still takes effect
        #pjb70.nixosModule
        #nix-snapd.nixosModules.default
        #pjb70.nixosModule
        ./configuration.nix        
        ];
    };

   };

}
