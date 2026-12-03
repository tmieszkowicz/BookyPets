{
  description = "BookyPets development environment";
  inputs.nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";

  outputs =
    { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      packages.x86_64-linux.default = pkgs.stdenv.mkDerivation {
        name = "bookypets-dev";
        nativeBuildInputs = with pkgs; [
          dotnet-sdk_10
          dotnet-ef
          sqlite
          nodejs_22
          docker
        ];
        shellHook = ''
          export JwtSettings__Secret="random-string-at-least-32-characters-long"
          export JwtSettings__Issuer="BookyPets"
          export JwtSettings__Audience="BookyPets"
          export JwtSettings__TokenExpirationInMinutes="60"
        '';
      };
    };
}
