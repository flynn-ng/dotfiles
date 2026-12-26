{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    git
    curl
    neovim
    fzf
    ripgrep
    zoxide
    stow
    eza
    jq
    fd
    bat
    direnv
    tlrc
    lazygit

    starship

    claude-code

    bitwarden-cli
    github-copilot-cli
  ];
}
