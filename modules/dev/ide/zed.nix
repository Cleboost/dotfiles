_: {
  flake.modules.nixos.default =
    { config, lib, ... }:
    let
      cfg = config.my.dev.ide.zed;
    in
    {
      options.my.dev.ide.zed.enable = lib.mkEnableOption "Zed editor";

      config = lib.mkIf cfg.enable {
        hm = { pkgs, ... }: {
          programs.zed-editor = {
            enable = true;
            extraPackages = with pkgs; [ nixd ];

            userSettings = {
              auto_install_extensions = {
                csv = true;
                "discord-presence" = true;
                emmet = true;
                html = true;
                just = true;
                make = true;
                nix = true;
                toml = true;
              };

              languages.Nix = {
                tab_size = 2;
                language_servers = [
                  "nixd"
                  "!nil"
                ];
              };

              language_models = {
                openai_compatible = {
                  "IA Cleboost" = {
                    api_url = "https://ai.cleboost.com/compat";
                    available_models = [
                      {
                        name = "custom-nim/nvidia/nemotron-3.5-lightning-30b-a3b";
                        display_name = "Nemotron 3.5 Lightning 30B";
                        max_tokens = 131072;
                        max_output_tokens = 32768;
                        max_completion_tokens = 32768;
                        capabilities = {
                          tools = true;
                          images = false;
                          parallel_tool_calls = true;
                          prompt_cache_key = false;
                          chat_completions = true;
                          interleaved_reasoning = false;
                        };
                      }
                    ];
                  };
                };
              };

              proxy = "";
              restore_on_startup = "last_workspace";
              cli_default_open_behavior = "existing_window";

              project_panel = {
                dock = "left";
              };
              outline_panel = {
                dock = "left";
              };
              collaboration_panel = {
                dock = "left";
              };
              git_panel = {
                dock = "left";
              };

              agent = {
                default_model = {
                  provider = "IA Cleboost";
                  model = "nim/moonshotai/kimi-k3.1";
                  enable_thinking = false;
                };
                commit_message_model = {
                  model = "nim/nvidia/nemotron-3.5-lightning-30b-a3b";
                  provider = "IA Cleboost";
                  enable_thinking = false;
                };
                commit_message_instructions = ''
                  Generate a Git commit message following the Conventional Commits specification.

                  Requirements:
                  - Write everything in English.
                  - Use the format: <type>(<scope>): <short imperative summary>
                  - If the change is significant, add a blank line followed by bullet points describing the key changes.
                  - Keep the summary under 72 characters.
                  - Use the imperative mood (e.g. add, fix, refactor, remove).
                  - Do not mention files unless necessary.
                  - Group related changes instead of listing every modified file.
                  - Focus on the intent and impact of the change.
                  - If the change is trivial (formatting, dependency bump, typo, etc.), output only the summary line.
                  - Do not wrap the message in code fences.
                  - Output only the commit message.

                  Use Conventional Commit types when appropriate: feat, fix, refactor, perf, docs, style, test, build, ci, chore, revert.
                '';
                dock = "right";
                favorite_models = [ ];
                model_parameters = [ ];
              };

              edit_predictions = {
                provider = "copilot";
                # open_ai_compatible_api = {
                #   api_url = "https://integrate.api.nvidia.com/v1/";
                #   model = "deepseek-ai/deepseek-v4.1-flash";
                # };
              };

              agent_servers = {
                # kilo = {
                #   type = "registry";
                #   default_config_options = {
                #     model = "kilo/kilo-auto/free";
                #   };
                # };
                github-copilot-cli = {
                  type = "registry";
                };
                antigravity = {
                  type = "registry";
                };
                # cursor = {
                #   type = "registry";
                # };
                # claude-acp = {
                #   type = "registry";
                #   favorite_config_option_values = {
                #     effort = [ "low" ];
                #     model = [ "sonnet" ];
                #   };
                #   default_config_options = {
                #     mode = "bypassPermissions";
                #     effort = "low";
                #     model = "sonnet";
                #   };
                # };
              };

              icon_theme = {
                mode = "dark";
                light = "Zed (Default)";
                dark = "Zed (Default)";
              };

              ui_font_size = 16;
              buffer_font_size = 15;

              theme = {
                mode = "dark";
                light = "One Light";
                dark = "Ayu Dark";
              };
            };
          };

          xdg.mimeApps.defaultApplications = {
            "text/plain" = "dev.zed.Zed.desktop";
            "application/toml" = "dev.zed.Zed.desktop";
          };
        };
      };
    };
}
