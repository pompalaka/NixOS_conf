{ config, pkgs, ... }:

{
  home.username = "fill";
  home.homeDirectory = "/home/fill";

  # Программы, которые ты хочешь настроить через HM
  programs.home-manager.enable = true;

  # Тот самый Zsh промпт потом переедет сюда
  programs.zsh = {
    enable = true;
  };

  home.stateVersion = "25.11"; 
}
