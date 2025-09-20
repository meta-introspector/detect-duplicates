{
  description = "Nix flake for the detect-duplicates tool.";

  inputs = {
    nixpkgs.url = "github:meta-introspector/nixpkgs/feature/CRQ-016-nixify";
    flake-utils.url = "github:meta-introspector/flake-utils/feature/CRQ-016-nixify";
    naersk.url = "github:meta-introspector/naersk/feature/CRQ-016-nixify";
  };

  outputs = { self, nixpkgs, flake-utils, naersk, ... }@inputs:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        naersk-lib = naersk.lib.${system}.override { nixpkgs = pkgs; }; # Use this flake's nixpkgs
      in
      {
        packages.default = naersk-lib.buildPackage {
          pname = "detect-duplicates";
          version = "0.1.0"; # Placeholder, ideally read from Cargo.toml
          src = ./.;
          # Add any necessary nativeBuildInputs or buildInputs here
          # For a simple Rust binary, often just pkg-config is enough for nativeBuildInputs
          nativeBuildInputs = with pkgs; [
            pkg-config
          ];
          buildInputs = with pkgs; [
            # Add any runtime dependencies if needed
          ];
        };

        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            bash
            git
            cargo
            rustc
            # Add any other development tools here
          ];
          shellHook = ''
            echo "Welcome to the detect-duplicates development shell!"
          '';
        };
      }
    );
}