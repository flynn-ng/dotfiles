{ ... }: {
  homebrew = {
    enable = true;
    brews = [
      "podman"
    ];
    casks = [
      "the-unarchiver"
      "firefox"
      "keycastr"
      "cloudflare-warp"
      "steam"
      "stremio"
      "ghostty"
      "raycast"
      "discord"
      "sf-symbols"
      "claude"
    ];
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.upgrade = true;
  };
}
