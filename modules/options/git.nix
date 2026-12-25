{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Fancier diffs
    delta

    # Gitea CLI
    tea
  ];

  # Configure git
  programs.git = {
    enable = true;
    
    # Use Delta for diffs
    config = {
      core.pager = "delta";
      interactive.diffFilter = "delta --color-only";
      merge.conflictStyle = "zdiff3";
      delta = {
        navigate = true;
        line-numbers = true;
        hyperlinks = true;
      };
    
      # Add user config 
      user.name = "Henrik Xavier Nepstad";
      user.email = "github@topheinz.com";

      # Gitea credentials via tea CLI
      credential."https://git.nepstad.it" = {
        helper = "!tea logins helper";
      };

      # Allow for SSH signing
      #gpg.format = "ssh";
      #user.signingkey = "~/.ssh/GitHub-SigningKey.pub";
      #commit.gpgsign = true;
      #tag.gpgsign = true;
    };

    
  };


}
