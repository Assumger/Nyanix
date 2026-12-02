{ config, pkgs, ... }:

let
  swaylock = "${config.programs.swaylock.package}/bin/swaylock";
in

{
  # gestión de inactividad y suspensión
  services.swayidle = {
    enable = true;

    timeouts = [
      {
        # bloquear la sesión
        timeout = 600;
        command = "${swaylock} -f";
      }
      {
        # apagar la pantalla
        timeout = 900;
        command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
      }
      {
        # suspender el equipo
        timeout = 1200;
        command = "${pkgs.systemd}/bin/systemctl suspend";
      }
    ];

    events = {
      # bloquear antes de suspender
      before-sleep = "${swaylock} -f";

      # atender solicitudes de bloqueo
      lock = "${swaylock} -f";
    };
  };
}