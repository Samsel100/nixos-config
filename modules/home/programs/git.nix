{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings.user.name = "Samsel100";
    settings.user.email = "samtorn123@gmail.com";
  };
}