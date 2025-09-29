{ pkgs, videoDriver, username, hostname, browser, editor, terminal, terminalFileManager, config, lib, ... }: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/hardware/video/${videoDriver}.nix
    ../../modules/hardware/drives
    ../common.nix
    ../../modules/storage/disks 
    ../../modules/scripts
    ../../modules/desktop/hyprland
    # ../../modules/desktop/i3-gaps
    ../../modules/programs/games
    ../../modules/programs/browser/${browser}
    ../../modules/programs/terminal/${terminal}
    ../../modules/programs/editor/${editor}
    ../../modules/programs/cli/${terminalFileManager}
    ../../modules/programs/cli/starship
    ../../modules/programs/cli/tmux
    ../../modules/programs/cli/direnv
    ../../modules/programs/cli/lazygit
    ../../modules/programs/cli/cava
    ../../modules/programs/cli/btop
    ../../modules/programs/shell/bash
    ../../modules/programs/shell/zsh
    ../../modules/programs/media/discord
    ../../modules/programs/media/spicetify
    # ../../modules/programs/media/youtube-music
    ../../modules/programs/media/thunderbird
    ../../modules/programs/media/obs-studio
    ../../modules/programs/media/mpv
    ../../modules/programs/misc/tlp
    ../../modules/programs/misc/thunar
    ../../modules/programs/misc/lact
    # ../../modules/programs/misc/nix-ld
    # ../../modules/programs/misc/virt-manager
  ];

  home-manager.sharedModules = [
    (_: {
      home.packages = with pkgs; [
        obsidian
        protonvpn-gui
        github-desktop
        krita
        telegram-desktop
        temurin-bin-17
        javaPackages.openjfx17
        appimage-run
        kdePackages.kdenlive
        pkgs.vscodium
      ];

      home.file.".bashrc".text = ''
        # Java 17
        alias java17="${pkgs.temurin-bin-17}/bin/java"
        alias javac17="${pkgs.temurin-bin-17}/bin/javac"
        export PATH=${pkgs.javaPackages.openjfx17}/bin:$PATH
      '';
    })
  ];

  environment.systemPackages = with pkgs; [

  ];

  networking.hostName = hostname;

  services.syncthing = {
    enable = true;
    openDefaultPorts = true;
    user = "${username}";
    dataDir = "/home/${username}";
    configDir = "/home/${username}/.config/syncthing";
  };
}
