{ config, pkgs, ... }:
{
  home.username = "addynix";
  home.homeDirectory = "/home/addynix";
  home.stateVersion = "26.11";

  programs.bash = {
    enable = true;
    shellAliases = {
      btw = "echo i use nixos, btw";
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Your Name";
      email = "you@example.com";
    };
  };
}
