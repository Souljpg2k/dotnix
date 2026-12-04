{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
    functions.fish_prompt = ''
      set -l last $status
      set -l col white
      if test $last -ne 0
        set col red
      end
      echo -n (set_color blue)(prompt_pwd)(set_color --reset)
      echo -n (fish_git_prompt)
      echo -n (set_color $col)' $ '(set_color --reset)
    '';
    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      mpp = "mpvpaper -f -o 'no-audio --loop-playlist shuffle hwdec=vaapi' DVI-D-1";
      nrs = "sudo nixos-rebuild switch --flake ~/dotnix#nixos-btw";
      ncg = "sudo nix-collect-garbage -d";
    };
  };
}
