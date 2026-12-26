{ ... }: {
  nixpkgs.config.allowUnfree = true;

  # tmux 3.7c requires an explicit --enable-jemalloc/--disable-jemalloc flag to
  # configure on Darwin (calloc(3) zeroing bug), and nixpkgs-unstable hasn't yet
  # promoted the upstream fix (NixOS/nixpkgs@56d4d710bd). Remove once it has.
  # nixpkgs.overlays = [
  #   (final: prev: {
  #     tmux = prev.tmux.overrideAttrs (old: prev.lib.optionalAttrs prev.stdenv.hostPlatform.isDarwin {
  #       buildInputs = old.buildInputs ++ [ final.jemalloc ];
  #       configureFlags = old.configureFlags ++ [ "--enable-jemalloc" ];
  #     });
  #   })
  # ];
}
