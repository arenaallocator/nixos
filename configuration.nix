{ config, lib, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  nixpkgs.config.allowUnfree = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  users.users.allocator = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  programs.niri.enable = true;

  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = true;
  services.displayManager.gdm.autoSuspend = false;
  services.gnome.gnome-remote-desktop.enable = true;
  services.xserver.enable = true;
  
  systemd.services.gnome-remote-desktop.wantedBy = [ "graphical.target" ];
  networking.firewall.allowedTCPPorts = [ 3389 ];

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  security.soteria.enable = true;
  services.udisks2.enable = true;

  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-mozc ];
    fcitx5.waylandFrontend = true;
  };

  security.pam.services.swaylock = { };

  services.openssh.enable = true;

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    vim
    git
    tree
    wget
    firefox
    wezterm        
    fuzzel           
    swaylock         
    xwayland-satellite 
    helix
    brave-origin
    slack
    vscode
    noctalia
    udiskie
    gammastep
    wl-clipboard
    cliphist
    kdePackages.dolphin
    hyprpicker
    grim
    slurp
    xdg-user-dirs
    fastfetch
    fish
    lazygit
    yazi
    go
  ];

  system.stateVersion = "26.11";
}
