/**
  Original author's home'nix files are always prefixed with `{ config, lib, pkgs, ... }:` header

  For `[latest]` and `[unstable]` parameters determine a solution (./../../nixos/programs/docker.nix also has the issue yet)
*/
{
  lib,
  pkgs, # latest,
  unstable,
  ...
}:
let
  inherit (lib)
    attrValues
    ;
in
{

  custom = {
    base = {
      desktop = {
        enable = true;
        laptop = true;
      };

    };

    programs = {
      nixbuild.enable = true;
    };

    development = {
      nix.nixos.enable = true;
    };
  };

  home.packages = attrValues {
    #with pkgs; [
    inherit (pkgs)
      shellharden
      shfmt
      sqlite
      xsel
      difftastic
      nix-prefetch
      pcmanfm
      wl-clipboard
      ;
  };

  programs = {
    element-desktop.enable = true;
    keepassxc.enable = true;
    chromium.enable = true;
  };

  xsession.windowManager.i3 = {
    enable = true;
    # i3 commands can be tested interactively, example:
    #     i3 'exec "wezterm start -- bash -c \"agetty --show-issue; read\""'
    # the read is to prevent bash from closing immediately again and could be enhanced to put a portion of
    # text, yo in this case, to the clipboard, accessible by xsel then
    #     read -e -i "yo" -r input && echo "$input" | xsel
    extraConfig = "include ~/.config/i3/config.d/*.conf";
    config.startup = [
      {
        # when this wezterm incantation is to be run on each $mod+shift+r rather use exec_always aka always=true; here
        # with just exec it only runs on first i3 start
        # also, wezterm cli spawn would only work if at least wezterm window was open already, thus wezterm start used here
        command = "wezterm start -- bash -lc 'agetty --show-issue; read'";
        always = false;
      }
    ];
  };

  xdg.enable = true;
}
