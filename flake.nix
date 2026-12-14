{
  description = "TaskWarrior Dev Environment";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    flake-utils.url = "github:numtide/flake-utils";
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
      rust-overlay,
    }:

    flake-utils.lib.eachDefaultSystem (
      system:

      let
        # Instantiate nixpkgs for this specific architecture
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ (import rust-overlay) ];
        };
      in

      {
        devShells.default = pkgs.mkShell {
          # Packages needed only at *build time* (compilers, linkers)
          nativeBuildInputs = with pkgs; [
            cmake
            gcc
            pkgs.rust-bin.stable.latest.default
            pkg-config
            bear
            gdb
          ];

          # Libraries linked into your binary
          buildInputs = with pkgs; [
            libuuid
            fish
            bash-completion
          ];

          # Arbitrary env vars available in the shell
          RUST_LOG = "debug";

          # Bash commands run when the shell starts.
          shellHook = ''
            echo "Welcome to my dev shell!"
          '';
        };
      }
    );
}
