{
  description = "NixOS mínimo com Hyprland e Firefox";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyprland.url = "github:hyprwm/Hyprland";
  };

  outputs = { self, nixpkgs, hyprland, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        /etc/nixos/configuration.nix
        {
          imports = [ hyprland.nixosModules.default ];
          programs.hyprland = {
            enable = true;
            xwayland.enable = true;
          };
          environment.systemPackages = with pkgs; [ firefox kitty wofi ];
          services.getty.autologinUser = "bruno";
        }
      ];
    };
  };
}
