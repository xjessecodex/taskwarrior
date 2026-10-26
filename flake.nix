{
  description = "My first flake!";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.05";
  };

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShells.${system}.timewarrior = pkgs.mkShell {
        packages = [ pkgs.hello ];
        shellhook = ''
          ${pkgs.hello}/bin/hello
        '';
      };
    };
}
