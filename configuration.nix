
{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "addynix"; # Define your hostname.

  networking.wireless.enable = true;
  time.timeZone = "Asia/Kolkata";
  services.displayManager.ly.enable = true; 
 # Enable the X11 windowing system.
 # services.xserver.enable = true;
services.xserver = {
    enable = true;
    #autoRepeatDelay = 200;
    #autoRepeatInterval = 35;
    #windowManager.qtile.enable = true;
    desktopManager.xfce.enable = true;
  };
services.openssh = {
	enable = true;
	openFirewall = true;
	ports = [ 22 ];
	settings = {
	PasswordAuthentication = true;
};
};
 
# Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.addynix = {
    isNormalUser = true;
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

 programs.firefox.enable = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    tree-sitter
    gcc
    alacritty
    ghostty
  ];

  programs.mtr.enable = true;
  programs.gnupg.agent = {
  enable = true;
  enableSSHSupport = true;
  };
  
 fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];


programs.starship.enable = true;

programs.neovim = {
  enable = true;
  defaultEditor = true;  # sets $EDITOR to nvim
  viAlias = true;
  vimAlias = true;       # typing vim opens nvim
};


services.displayManager.defaultSession = "xfce";

system.stateVersion = "26.11"; # Did you read the comment?

}

