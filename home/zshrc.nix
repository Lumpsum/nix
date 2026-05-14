{
  pkgs,
  lib,
  config,
  ...
}:

{
  options = {
    zshrc.enable = lib.mkEnableOption "enable zshrc";
    zshrc.geminiApiKey = lib.mkEnableOption "export GEMINI_API_KEY from sops" // {
      default = true;
    };
    zshrc.openaiApiKey = lib.mkEnableOption "export OPENAI_API_KEY from sops";
    zshrc.claudeCodeToken = lib.mkEnableOption "export CLAUDE_CODE_OAUTH_TOKEN from sops" // {
      default = true;
    };
  };

  config = lib.mkIf config.zshrc.enable {
    home.packages = with pkgs; [ fzf zoxide eza direnv fd ];

    programs.zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      initContent = ''
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow'

        ${lib.optionalString config.zshrc.geminiApiKey ''
          export GEMINI_API_KEY=$(cat ${config.sops.secrets.gemini_key.path})
        ''}
        ${lib.optionalString config.zshrc.openaiApiKey ''
          export OPENAI_API_KEY=$(cat ${config.sops.secrets.chatgpt_key.path})
        ''}
        ${lib.optionalString config.zshrc.claudeCodeToken ''
          export CLAUDE_CODE_OAUTH_TOKEN=$(cat ${config.sops.secrets.claude_code_key.path})
        ''}

        [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

        eval "$(zoxide init zsh)"

        source <(fzf --zsh)

        if command -v pyenv 2>&1 >/dev/null
        then
            export PYENV_ROOT="$HOME/.pyenv"
            [[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
            eval "$(pyenv init -)"
        fi

        function y() {
            local tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
            yazi "$@" --cwd-file="$tmp"
            if cwd="$(cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
                builtin cd -- "$cwd"
            fi
            rm -f -- "$tmp"
        }

        alias awsprofiles='aws configure list-profiles'

        function awsuse() {
          local profile=$(aws configure list-profiles | fzf --prompt="AWS Profile > " --height=40%)
          if [[ -n "$profile" ]]; then
            export AWS_PROFILE=$profile
            eval "$(aws configure export-credentials --profile $profile --format env)"
            echo "✓ Switched to: $profile"
          fi
        }

        function awsenv() {
          eval "$(aws configure export-credentials --profile $1 --format env)"
          aws sts get-caller-identity
        }

        alias awswho='aws sts get-caller-identity'

        alias awslogin='aws sso login --sso-session my-sso'

        eval "$(direnv hook zsh)"
      '';

      shellAliases = {
        l = "eza -l --icons --git -a";
        lt = "eza --tree --level=2 --long --icons --git";
        ltree = "eza --tree --level=2  --icons --git";
      };

      oh-my-zsh = {
        enable = true;
        plugins = [ "git" ];
        theme = "robbyrussell";
      };
    };
  };
}
