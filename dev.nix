{ pkgs, ... }: {
  # Nixpkgs channel configuration
  channel = "stable-24.05"; [cite: 1]

  # Essential packages for Virtualization and Development
  packages = [
    pkgs.unzip
    pkgs.openssh
    pkgs.git
    pkgs.qemu_kvm [cite: 2]
    pkgs.sudo
    pkgs.cdrkit
    pkgs.cloud-utils [cite: 2]
    pkgs.qemu [cite: 2]
    pkgs.wget
    pkgs.libosinfo
  ];

  # Environment variables configuration
  env = {}; [cite: 3]

  idx = {
    extensions = [
      "Dart-Code.flutter"
      "Dart-Code.dart-code"
    ]; [cite: 4]
    
    workspace = {
      # Workspace setup hooks
      onCreate = { }; [cite: 5]
    };

    previews = {
      enable = false; [cite: 7]
    };
  };
} [cite: 8]