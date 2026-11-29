{
  description = "A very simple text file template renderer";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: rec {
        tmpl = pkgs.buildGoModule {
          pname = "tmpl";
          version = self.shortRev or self.dirtyShortRev or "dev";
          src = self;
          vendorHash = "sha256-BPPfRFob5KkK3JO8RmhiZlInL+d0EmOPvFo0efOfiWQ=";

          meta = {
            description = "A very simple text file template renderer";
            homepage = "https://github.com/isobit/tmpl";
            mainProgram = "tmpl";
          };
        };
        default = tmpl;
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            gnumake
            go
            golangci-lint
          ];
        };
      });
    };
}
