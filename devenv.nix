{ pkgs, ... }:
{
  packages = with pkgs; [
    htmlhint
    live-server
    stylelint
  ];

  git-hooks.hooks = {
    nixfmt.enable = true;
    statix.enable = true;

    check-yaml.enable = true;
    check-toml.enable = true;

    check-json = {
      enable = true;
      types = [ "file" ];
      files = "(\\.json$|^devenv\\.lock$)";
    };

    trim-trailing-whitespace.enable = true;
    end-of-file-fixer.enable = true;
    check-added-large-files = {
      enable = true;
      args = [ "--maxkb=500" ];
    };

    prettier = {
      enable = true;
      files = "\\.(html|css|svg|md)$";
      excludes = [ "^vendor/" ];
      settings = {
        check = true;
        list-different = false;
        write = false;
      };
    };

    htmlhint = {
      enable = true;
      name = "htmlhint";
      entry = "htmlhint";
      files = "\\.html$";
      language = "system";
    };

    stylelint = {
      enable = true;
      name = "stylelint";
      entry = "stylelint --config .stylelintrc.json";
      files = "\\.css$";
      excludes = [ "^vendor/" ];
      language = "system";
    };

    "markdownlint-cli2".enable = true;

    vale = {
      enable = true;
      files = "\\.html$";
    };
  };
}
