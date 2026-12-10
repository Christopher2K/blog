{ pkgs, ... }:

{
  packages = [ pkgs.git ];

  languages.javascript = {
    enable = true;
    package = pkgs.nodejs_24;
    pnpm.enable = true;
  };

  # husky/lint-staged run from pnpm scripts; no Nix-managed git hooks.
  enterShell = ''
    node --version
    pnpm --version
  '';
}
