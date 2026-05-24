{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";
    jackify-appimage = {
      url = "https://github.com/Omni-guides/Jackify/releases/download/v0.6.0.1/Jackify.AppImage";
      flake = false;
    };
  };

  outputs =
    { nixpkgs, ... }@inputs:
    {
      packages = builtins.listToAttrs (
        map (system: {
          name = system;
          value =
            with import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            }; rec {

              jackify = pkgs.callPackage (import ./pkg/appimage-default.nix) {
                src = inputs.jackify-appimage;
                pname = "jackify";
                version = "v0.6.0.1";
                extraPkgs =
                  pkgs: with pkgs; [
                    python3
                    zstd
                    protontricks
                  ];
              };

              default = jackify;
            };
        }) [ "x86_64-linux" ]
      );
    };
}
