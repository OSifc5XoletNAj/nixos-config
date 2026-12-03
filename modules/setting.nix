{ config, pkgs, ... }:
{
  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;
  
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  programs.bash.promptInit = ''
    PS1='\[\e[1;32m\][\u@\h:\w]\$\[\e[0m\] '
    '';
  
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
}
