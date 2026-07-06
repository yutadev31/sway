{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        depsBuildBuild = with pkgs; [
          pkg-config
        ];

        nativeBuildInputs = with pkgs; [
          meson
          cmake
          ninja
          pkg-config
          wayland-scanner
          scdoc
        ];

        buildInputs = with pkgs; [
          libGL
          wayland
          libxkbcommon
          pcre2
          json_c
          libevdev
          pango
          cairo
          libinput
          gdk-pixbuf
          librsvg
          wayland-protocols
          libdrm
          libxcb-wm
          (wlroots_0_19.override { enableXWayland = true; })
        ];
      in
      {
        devShells.default = pkgs.mkShell {
          inherit depsBuildBuild nativeBuildInputs buildInputs;
        };
      }
    );
}
