{ config, ... }:
{
  programs.git = {
    enable = true;
    config = {
      user = {
        name = config.myUser.gitName;
        email = config.myUser.gitEmail;
      };
      init = {
        defaultBranch = "main";
      };
      core = {
        autocrlf = "input";
      };
    };
  };
}
