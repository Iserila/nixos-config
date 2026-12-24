{ ... }: {
  programs.git = {
    enable = true;
    settings = {
      user.name = "Iserila";
      user.email = "me@iserila.com";
      init.defaultBranch = "main";
    };
    ignores = [
      ".venv"
      ".direnv"
    ];
    includes = [
      {
        condition = "gitdir:~/school/";
        path = "~/.config/git/school";
      }
    ];
  };
}
