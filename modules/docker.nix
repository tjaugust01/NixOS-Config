{ pkgs, ... }:
{
  system.activationScripts.dockerDesktopUsrBin = {
    text = ''
      mkdir -p /usr/bin
      for cmd in test whoami sh env mount umount; do
        if [ -x "${pkgs.coreutils}/bin/$cmd" ] && [ ! -e "/usr/bin/$cmd" ]; then
          ln -s "${pkgs.coreutils}/bin/$cmd" "/usr/bin/$cmd"
        elif [ -x "${pkgs.bashInteractive}/bin/$cmd" ] && [ ! -e "/usr/bin/$cmd" ]; then
          ln -s "${pkgs.bashInteractive}/bin/$cmd" "/usr/bin/$cmd"
        elif [ -x "${pkgs.util-linux}/bin/$cmd" ] && [ ! -e "/usr/bin/$cmd" ]; then
          ln -s "${pkgs.util-linux}/bin/$cmd" "/usr/bin/$cmd"
        fi
      done
    '';
  };
}
