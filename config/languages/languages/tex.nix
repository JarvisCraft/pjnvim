{ pkgs, ... }:
{
  lsp.servers.texlab.enable = true;

  plugins = {
    vimtex = {
      enable = true;
      settings = {
        view_enabled = true;
        view_automatic = true;
        view_method = "zathura";
        format_enabled = true;
        fold_enabled = true;
      };
      # texlivePackage = pkgs.texlive.combined.scheme-full;
      texlivePackage = pkgs.texliveFull;
    };
    lsp.servers.ltex = {
      package = pkgs.ltex-ls-plus;
      cmd = [ "${pkgs.ltex-ls-plus}/bin/ltex-ls-plus" ];
    };
    ltex-extra = {
      enable = true;
      settings.load_langs = [
        "en-US"
        "ru-RU"
      ];
    };
    treesitter = {
      highlight.disable = [ "latex" ];
      settings.highlight = {
        additional_vim_regex_highlighting = [
          "latex"
          "markdown"
        ];
      };
    };
  };
}
