{
  config,
  pkgs,
  ...
}: {
  programs = {
    dconf.enable = true;
    seahorse.enable = true;
    fuse.userAllowOther = true;
    virt-manager.enable = true;
    mtr.enable = true;

    gnupg.agent = {
      enable = true;
      enableSSHSupport = true;
    };

    thunar = {
      enable = true;
      plugins = with pkgs; [
        thunar-archive-plugin
        thunar-volman
      ];
    };
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs;
    [
      # kingler has some serious bugs
      # e.g. because names are changed, pokemon with different forms are just... not printable to the terminal
      # so `kingler name shaymin` doesn't work, and neither does `kingler name shaymin`
      # customPkgs.kingler
      # customPkgs.datacorn

      (agda.withPackages [
        agdaPackages._1lab
        agdaPackages.agda-categories
        agdaPackages.cubical
        agdaPackages.standard-library
      ])
      # fails to build 2025-11-15
      # ardour
      amdgpu_top
      brightnessctl
      ddcutil
      claude-code # unfortunately needed for work
      clementine
      clock-rs
      dust
      libretro.swanstation
      # marked unsafe
      # element-desktop
      edopro # YGO simulator
      eza
      ffmpeg
      file-roller
      fzf
      # fails to build 2026-01-01
      # gemini-cli
      gimp
      gtop
      tuigreet
      hyprpicker
      handbrake
      icu
      imv
      jq
      killall
      krabby
      lc0
      libnotify
      libvirt
      lm_sensors
      lmms
      lxqt.lxqt-policykit
      mask
      masklint
      mpv
      nicotine-plus
      notes
      obs-studio
      opencode # for work
      outfox
      pavucontrol
      pciutils
      pcsx2
      picard
      playerctl
      prusa-slicer
      qbittorrent-enhanced
      quickemu
      ripgrep
      scid-vs-pc
      socat
      stockfish
      unrar
      unzip
      usbutils
      v4l-utils
      vlc
      webcord
      wget
      xrandr
      yt-dlp
      zoxide
    ]
    ++ lib.optionals config.variables.gaming [
      # TODO: move retroarch to ../home, add config
      cemu # wii u emu
      dolphin-emu # wii/gcn emu
      joycond
      joycond-cemuhook
      lumafly # HK mod manager
      melonds #nds emu
      osu-lazer-bin
      prismlauncher # minecraft launcher
      # # fails to build 2026-01-01
      # retroarch-free # generic emu
    ]
    ++ lib.optionals config.variables.gamedev [
      # broken 2026-01-01
      # aseprite
      godot
    ]
    ++ lib.optionals config.variables.music [
      # --- Utilities & Routing ---
      qpwgraph            # Visual patchbay for PipeWire
      pavucontrol         # Profile selection (Pro Audio mode)
      alsa-scarlett-gui   # Hardware mixer for Focusrite Scarlett (may require firmware)
      pipewire

      # --- DAWs ---
      (pkgs.symlinkJoin {
        name = "reaper-pw-jack";
        paths = [ pkgs.reaper ];
        buildInputs = [ pkgs.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/reaper \
            --prefix LD_LIBRARY_PATH : "${pkgs.pipewire.jack}/lib"
        '';
      })

      # --- Plugins (LV2/CLAP) ---
      lsp-plugins             # Includes latency meter, compressors, IR loader
      calf
      dragonfly-reverb
      gxplugins-lv2
      chow-centaur            # Klon Centaur emulation
      chow-phaser

      # --- Practice & Learning ---

      # --- Windows VST Compatibility --- Does not work due to incompatabilities between Meson and Wine
      yabridge
      yabridgectl
    ]
    ++ lib.optionals config.variables.silly [
      cmatrix
      cowsay
      fortune-kind
      pipes-rs
    ];
}
