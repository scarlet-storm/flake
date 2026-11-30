{ pkgs }: {
  zellij-no-terminal = pkgs.zellij.override {
    zellij-unwrapped = (pkgs.zellij-unwrapped.override { withTerminal = false; });
  };
}
