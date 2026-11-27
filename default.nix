{ }:

let
  rust_overlay = import (
    builtins.fetchGit {
      name = "rust-overlay-nov-27-2026";
      url = "https://github.com/oxalica/rust-overlay/";
      ref = "refs/heads/master";
      rev = "8771c4aba509d6efb8bf376fd8cb657cce52b013";
    }
  );
  pkgs = import (builtins.fetchGit {
    name = "nixpkgs-nixos-nov-27-2026";
    url = "https://github.com/nixos/nixpkgs/";
    ref = "refs/heads/nixos-26.11";
    rev = "3068c73a96a6979ee8e72e7196577d0bd842d412";
  }) { overlays = [ rust_overlay ]; };
  rust_toolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
in
pkgs.mkShell {
  buildInputs = [
    rust_toolchain
    pkgs.gnumake
    pkgs.clang
    pkgs.pkg-config
    pkgs.llvmPackages.libclang
  ];

  shellHook = ''
    export LIBCLANG_PATH="${pkgs.libclang.lib}/lib"
  '';
}
