{
  config,
  lib,
  pkgs,
  hostName,
  osConfig,
  ...
}:

let
  manageWorkspacesLine = "";
  autostartLines = lib.concatMapStringsSep "\n" (
    cmd: "        hl.exec_cmd(${builtins.toJSON cmd})"
  ) osConfig.my.desktop.hyprland.autostart;

  execsLua = ''
    hl.on("hyprland.start", function()
        hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_CLASS")
        hl.exec_cmd("systemctl --user start nixos-fake-graphical-session.target")
        hl.exec_cmd("systemctl --user restart xdg-desktop-portal-hyprland.service xdg-desktop-portal.service")
        hl.exec_cmd("noctalia")
        hl.exec_cmd("hyprctl dispatch 'hl.dsp.submap(\"global\")'")
        hl.exec_cmd("systemctl --user start localsearch-3.service")
    ${manageWorkspacesLine}
    ${autostartLines}
    end)

    local ok, groups = pcall(require, "autostart._groups")
    if ok and type(groups) == "table" then
        for _, group in ipairs(groups) do
            pcall(require, "autostart." .. group)
        end
    end
  '';
in
{
  imports = lib.optionals (builtins.pathExists (./_hosts + "/${hostName}.nix")) [
    (./_hosts + "/${hostName}.nix")
  ];

  xdg.configFile = {
    "hypr/hyprland.lua" = {
      source = ./files/hyprland.lua;
      force = true;
    };
    "hypr/custom.lua".source = ./files/custom.lua;
    "hypr/core/env.lua".source = ./files/core/env.lua;
    "hypr/core/general.lua".source = ./files/core/general.lua;
    "hypr/core/execs.lua".text = execsLua;
    "hypr/core/monitors.lua".text = lib.mkDefault (builtins.readFile ./files/core/monitors.lua);
    "hypr/binds".source = ./files/binds;
    "hypr/rules".source = ./files/rules;
    "hypr/theme".source = ./files/theme;
    "hypr/scripts".source = ./files/scripts;
    "hypr/move-special.sh".source = ./files/move-special.sh;
  };
}
