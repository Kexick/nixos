{pkgs, ...}: {
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor-fhs;
    userSettings = {
      window_title_format = "\${projectName}\${separator}\${fileName}";
      auto_update = false;
      proxy = "socks5h://127.0.0.1:1083";
      disable_ai = true;
      cli_default_open_behavior = "existing_window";
      markdown_preview = {
        font_size = 24.0;
      };
      mouse_wheel_zoom = true;
      terminal = {
        font_size = 24.0;
      };
      preview_tabs = {
        enable_preview_from_file_finder = true;
        enable_preview_from_multibuffer = false;
        enable_preview_multibuffer_from_code_navigation = true;
        enable_keep_preview_on_code_navigation = false;
      };
      tab_bar = {
        show_pinned_tabs_in_separate_row = false;
      };
      tabs = {
        file_icons = true;
        git_status = true;
      };
      status_bar = {
        show_active_file = true;
      };
      title_bar = {
        show_menus = false;
        show_user_picture = true;
        show_user_menu = true;
        show_sign_in = true;
        show_branch_status_icon = true;
      };
      inlay_hints = {
        enabled = true;
      };
      show_whitespaces = "boundary";
      format_on_save = "on";
      indent_guides = {
        line_width = 1;
        active_line_width = 2;
        background_coloring = "disabled";
        coloring = "indent_aware";
      };
      vim = {
        cursor_shape = {
          insert = "bar";
        };
        use_system_clipboard = "never";
        use_smartcase_find = true;
        toggle_relative_line_numbers = true;
      };
      minimap = {
        max_width_columns = 70;
        thumb = "hover";
        show = "auto";
      };
      gutter = {
        git_gutter_width = "default";
      };
      relative_line_numbers = "disabled";
      autosave = "off";
      edit_predictions = {
        allow_data_collection = "no";
        provider = "none";
      };
      active_pane_modifiers = {
        border_size = 1.0;
      };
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
        commit_editor = "expanded";
        show_count_badge = false;
        commit_title_max_length = 72;
        dock = "left";
      };
      diff_view_style = "unified";
      code_lens = "menu";
      languages = {
        QML = {
          document_symbols = "on";
          tab_size = 2;
          show_completion_documentation = true;
        };
        Nix = {
          language_servers = ["nixd" "!nil"];
          formatter = {
            external = {
              command = "alejandra";
              arguments = ["--quiet" "--"];
            };
          };
          inlay_hints = {
            show_background = true;
            enabled = true;
          };
          completions = {
            words = "enabled";
          };
          show_whitespaces = "boundary";
          format_on_save = "on";
        };
      };
      semantic_tokens = "combined";
      which_key = {
        enabled = true;
      };
      cursor_shape = "underline";
      cursor_animation = {
        enabled = true;
      };
      buffer_line_height = "comfortable";
      buffer_font_family = "Consolas";
      buffer_font_fallbacks = ["JetBrainsMono Nerd Font Mono"];
      telemetry = {
        diagnostics = false;
        metrics = false;
        anthropic_retention = false;
      };
      icon_theme = {
        mode = "light";
        light = "Zed (Default)";
        dark = "Zed (Default)";
      };
      vim_mode = true;
      ui_font_size = 22.0;
      buffer_font_size = 18.0;
      theme = {
        mode = "dark";
        light = "Transparent Light";
        dark = "Transparent Dark";
      };
      hover_popover_enabled = true;
      hover_popover_sticky = true;
    };
    userKeymaps = [
      {
        bindings = {
          shift-h = "editor::Outdent";
          shift-j = "editor::MoveLineDown";
          shift-k = "editor::MoveLineUp";
          shift-l = "editor::Indent";
          "space s" = "editor::SortLinesCaseSensitive";
          "space shift-s" = "editor::ReverseLines";
          "space y" = ["workspace::SendKeystrokes" "\" + y"];
        };
        context = "Editor && vim_mode == visual";
      }
      {
        bindings = {escape = "terminal::ToggleViMode";};
        context = "Terminal && !vi_mode";
      }
      {
        bindings = {
          a = "terminal::ToggleViMode";
          i = "terminal::ToggleViMode";
          "space q" = "pane::CloseActiveItem";
          "space t" = "terminal_panel::Toggle";
        };
        context = "Terminal && vi_mode";
      }
      {
        bindings = {
          ctrl-enter = "git::Commit";
          escape = "git_panel::FocusChanges";
        };
        context = "GitPanel && CommitEditor";
      }
      {
        bindings = {
          ctrl-h = "workspace::ActivatePaneLeft";
          ctrl-j = "workspace::ActivatePaneDown";
          ctrl-k = "workspace::ActivatePaneUp";
          ctrl-l = "workspace::ActivatePaneRight";
        };
        context = "(Editor && vim_mode == normal && !menu) || (ProjectPanel && not_editing) || (OutlinePanel && not_editing) || (Terminal && vi_mode)";
      }
      {
        bindings = {
          a = "git::StageAll";
          c = "git::Commit";
          ctrl-h = "workspace::ActivatePaneLeft";
          ctrl-j = "menu::SelectNext";
          ctrl-k = "menu::SelectPrevious";
          ctrl-l = "workspace::ActivatePaneRight";
          escape = "workspace::ToggleRightDock";
          shift-a = "git::UnstageAll";
          space = "git::ToggleStaged";
        };
        context = "GitPanel && !Editor";
      }
      {
        bindings = {
          alt-h = "vim::ResizePaneRight";
          alt-j = "vim::ResizePaneDown";
          alt-k = "vim::ResizePaneUp";
          alt-l = "vim::ResizePaneLeft";
          ctrl-n = "pane::GoForward";
          shift-tab = "pane::ActivatePreviousItem";
          "space a" = "editor::SelectAll";
          "space c f" = "git::Commit";
          "space f f" = "file_finder::Toggle";
          "space f g" = "workspace::NewSearch";
          "space f s" = "project_symbols::Toggle";
          "space f w" = "pane::DeploySearch";
          "space g d" = "git::StageFile";
          "space g g" = "git_panel::ToggleFocus";
          "space h" = "editor::ToggleSelectedDiffHunks";
          "space n" = "editor::Cancel";
          "space p" = ["workspace::SendKeystrokes" "\" + p"];
          "space q" = "pane::CloseActiveItem";
          "space shift-w" = ["pane::CloseActiveItem" {save_intent = "skip";}];
          "space t" = "terminal_panel::Toggle";
          "space w" = "workspace::Save";
          "space x" = ["workspace::SendKeystrokes" ": x enter"];
          tab = "pane::ActivateNextItem";
        };
        context = "Editor && vim_mode == normal && !menu";
      }
      {
        bindings = {
          ctrl-j = "menu::SelectNext";
          ctrl-k = "menu::SelectPrevious";
        };
        context = "menu || (Picker > Editor) || (Picker && menu)";
      }
      {
        bindings = {"space f t" = "editor::Format";};
        context = "Editor && (vim_mode == normal || vim_mode == visual)";
      }
      {
        bindings = {
          shift-tab = "editor::ContextMenuPrevious";
          tab = "editor::ContextMenuNext";
        };
        context = "Editor && showing_completions";
      }
      {
        bindings = {ctrl-v = "editor::Paste";};
        context = "Editor && vim_mode == insert";
      }
      {unbind = {ctrl-q = "zed::Quit";};}
      {
        context = "FileFinder || FileFinder > Picker > Editor";
        unbind = {ctrl-p = "file_finder::Toggle";};
      }
      {
        context = "Workspace";
        unbind = {"ctrl-`" = "terminal_panel::Toggle";};
      }
      {
        bindings = {
          "[" = "editor::GoToPreviousHunk";
          "]" = "editor::GoToHunk";
          a = "git::StageAll";
          alt-r = "workspace::ToggleReadOnlyFile";
          c = "git_panel::FocusEditor";
          d = "git::RestoreFile";
          enter = "menu::Confirm";
          f = "git::Fetch";
          n = "editor::GoToHunk";
          p = "git::Pull";
          q = "pane::CloseActiveItem";
          s = "git::StashAll";
          shift-a = "git::UnstageAll";
          shift-n = "editor::GoToPreviousHunk";
          shift-p = "git::Push";
          shift-s = "git::StashPop";
          space = "git::ToggleStaged";
        };
        context = "GitDiff > Editor && vim_mode == normal";
      }
    ];
    themes = {
      transparent = {
        "$schema" = "https://zed.dev/schema/themes/v0.2.0.json";
        author = "author";
        name = "Transparent";
        themes = [
          {
            appearance = "dark";
            name = "Transparent Dark";
            style = {
              background = "#0a0a0ad0";
              "background.appearance" = "blurred";
              border = "#2a2a2a40";
              "border.disabled" = "#131313";
              "border.focused" = "#69676c";
              "border.selected" = "#6e98ed";
              "border.transparent" = "#131313";
              "border.variant" = "#2a2a2a20";
              conflict = "#fd9353";
              created = "#7bd88f";
              deleted = "#fc618d";
              "drop_target.background" = "#2a2a2a25";
              "editor.active_line.background" = "#ffffff12";
              "editor.active_line_number" = "#f7f1ff";
              "editor.active_wrap_guide" = "#131313";
              "editor.background" = "#00000000";
              "editor.document_highlight.read_background" = "#383838";
              "editor.foreground" = "#f7f1ff";
              "editor.gutter.background" = "#00000000";
              "editor.highlighted_line.background" = "#2a2a2a20";
              "editor.indent_guide" = "#3a3a3a1a";
              "editor.indent_guide_active" = "#5a5a5a33";
              "editor.line_number" = "#525053";
              "editor.subheader.background" = "#1c1c1c";
              "editor.wrap_guide" = "#0f0f0f";
              "element.background" = "#363537";
              "element.hover" = "#2a2a2a30";
              "element.selected" = "#ffffff18";
              "elevated_surface.background" = "#0a0a0ad0";
              error = "#fc618d";
              "error.background" = "#1c1c1c";
              "error.border" = "#0f0f0f";
              "ghost_element.active" = "#2a2a2a18";
              "ghost_element.background" = "#1a1a1a08";
              "ghost_element.hover" = "#2a2a2a25";
              "ghost_element.selected" = "#ffffff18";
              hidden = "#8b888f";
              hint = "#8b888f";
              "hint.background" = "#1a1a1acc";
              "hint.border" = "#0f0f0f";
              ignored = "#525053";
              info = "#fce566";
              "info.background" = "#1c1c1c";
              "info.border" = "#0f0f0f";
              "link_text.hover" = "#f7f1ff";
              modified = "#fd9353";
              "pane_group.border" = "#0f0f0f";
              "panel.background" = "#00000000";
              "panel.focused_border" = "#6e98ed";
              "panel.indent_guide" = "#3a3a3a12";
              "panel.indent_guide_active" = "#3a3a3a1a";
              "panel.indent_guide_hover" = "#3a3a3a16";
              players = [
                {
                  background = "#f7f1ff";
                  cursor = "#f7f1ff";
                  selection = "#f7f1ff1a";
                }
                {
                  background = "#fc618d";
                  cursor = "#fc618d";
                  selection = "#fc618d1a";
                }
                {
                  background = "#7bd88f";
                  cursor = "#7bd88f";
                  selection = "#7bd88f1a";
                }
                {
                  background = "#fd9353";
                  cursor = "#fd9353";
                  selection = "#fd93531a";
                }
                {
                  background = "#fce566";
                  cursor = "#fce566";
                  selection = "#fce5661a";
                }
                {
                  background = "#948ae3";
                  cursor = "#948ae3";
                  selection = "#948ae31a";
                }
                {
                  background = "#5ad4e6";
                  cursor = "#5ad4e6";
                  selection = "#5ad4e61a";
                }
              ];
              predictive = "#8b888f";
              "scrollbar.thumb.background" = "#3a3a3a30";
              "scrollbar.thumb.border" = "#bab6c026";
              "scrollbar.thumb.hover_background" = "#f7f1ff26";
              "scrollbar.track.background" = "#00000000";
              "scrollbar.track.border" = "#00000000";
              "search.match_background" = "#383838";
              "status_bar.background" = "#0a0a0ad0";
              "surface.background" = "#0a0a0ad0";
              syntax = {
                attribute = {
                  color = "#5ad4e6";
                  font_style = "italic";
                };
                boolean = {color = "#948ae3";};
                comment = {
                  color = "#a1a1a1";
                  font_style = "italic";
                };
                "comment.doc" = {
                  color = "#69676c";
                  font_style = "italic";
                };
                constant = {color = "#948ae3";};
                constructor = {color = "#fc618d";};
                emphasis = {font_style = "italic";};
                "emphasis.strong" = {font_weight = 700;};
                function = {color = "#7bd88f";};
                keyword = {color = "#fc618d";};
                label = {color = "#7bd88f";};
                link_text = {color = "#fc618d";};
                link_uri = {color = "#7bd88f";};
                number = {color = "#948ae3";};
                operator = {color = "#a3aab7";};
                preproc = {color = "#948ae3";};
                property = {color = "#6eeded";};
                punctuation = {color = "#8b888f";};
                "punctuation.bracket" = {color = "#a3aab7";};
                "punctuation.delimiter" = {color = "#a3aab7";};
                "punctuation.list_marker" = {color = "#8b888f";};
                "punctuation.special" = {color = "#8b888f";};
                string = {color = "#6eed6e";};
                "string.escape" = {color = "#f7f1ff";};
                "string.regex" = {color = "#fce566";};
                "string.special" = {color = "#fd9353";};
                "string.special.path" = {color = "#edc96e";};
                "string.special.symbol" = {color = "#fd9353";};
                tag = {color = "#fc618d";};
                "text.literal" = {color = "#fce566";};
                title = {color = "#fce566";};
                type = {color = "#5ad4e6";};
                variable = {color = "#6e98ed";};
                "variable.member" = {color = "#6eeded";};
                "variable.parameter" = {color = "#ed6e6e";};
                "variable.special" = {
                  color = "#bab6c0";
                  font_style = "italic";
                };
              };
              "tab.active_background" = "#ffffff12";
              "tab.inactive_background" = "#00000000";
              "tab_bar.background" = "#00000000";
              "terminal.ansi.black" = "#363537";
              "terminal.ansi.blue" = "#6e98ed";
              "terminal.ansi.bright_black" = "#69676c";
              "terminal.ansi.bright_blue" = "#8fb0f2";
              "terminal.ansi.bright_cyan" = "#5ad4e6";
              "terminal.ansi.bright_green" = "#7bd88f";
              "terminal.ansi.bright_magenta" = "#948ae3";
              "terminal.ansi.bright_red" = "#fc618d";
              "terminal.ansi.bright_white" = "#f7f1ff";
              "terminal.ansi.bright_yellow" = "#fce566";
              "terminal.ansi.cyan" = "#5ad4e6";
              "terminal.ansi.green" = "#7bd88f";
              "terminal.ansi.magenta" = "#948ae3";
              "terminal.ansi.red" = "#fc618d";
              "terminal.ansi.white" = "#f7f1ff";
              "terminal.ansi.yellow" = "#fce566";
              "terminal.background" = "#00000000";
              text = "#f7f1ff";
              "text.accent" = "#fce566";
              "text.muted" = "#8b888f";
              "title_bar.background" = "#0a0a0ad0";
              "toolbar.background" = "#00000000";
              warning = "#fd9353";
              "warning.background" = "#1c1c1c";
              "warning.border" = "#0f0f0f";
            };
          }
          {
            appearance = "light";
            name = "Transparent Light";
            style = {
              background = "#a4a4a410";
              "background.appearance" = "blurred";
              border = "#00000018";
              "border.disabled" = "#c8c8cf";
              "border.focused" = "#7f7c86";
              "border.selected" = "#0a4bf0";
              "border.transparent" = "#00000000";
              "border.variant" = "#0000000d";
              conflict = "#e05a00";
              created = "#00862b";
              deleted = "#d1004f";
              "drop_target.background" = "#0000000f";
              "editor.active_line.background" = "#0000000a";
              "editor.active_line_number" = "#0e0e12";
              "editor.active_wrap_guide" = "#00000014";
              "editor.background" = "#00000000";
              "editor.document_highlight.read_background" = "#00000014";
              "editor.foreground" = "#0e0e12";
              "editor.gutter.background" = "#00000000";
              "editor.highlighted_line.background" = "#0000000a";
              "editor.indent_guide" = "#0000000f";
              "editor.indent_guide_active" = "#00000024";
              "editor.line_number" = "#7f7c86";
              "editor.subheader.background" = "#cacad1";
              "editor.wrap_guide" = "#0000000d";
              "element.background" = "#c8c8cf";
              "element.hover" = "#0000000c";
              "element.selected" = "#00000014";
              "elevated_surface.background" = "#dcdce2e8";
              error = "#d1004f";
              "error.background" = "#d6d6dc";
              "error.border" = "#b8b8c0";
              "ghost_element.active" = "#00000012";
              "ghost_element.background" = "#00000005";
              "ghost_element.hover" = "#0000000c";
              "ghost_element.selected" = "#00000014";
              hidden = "#4f4c55";
              hint = "#4f4c55";
              "hint.background" = "#d6d6dccc";
              "hint.border" = "#b8b8c0";
              ignored = "#7f7c86";
              info = "#b58900";
              "info.background" = "#d6d6dc";
              "info.border" = "#b8b8c0";
              "link_text.hover" = "#0e0e12";
              modified = "#e05a00";
              "pane_group.border" = "#00000014";
              "panel.background" = "#00000000";
              "panel.focused_border" = "#0a4bf0";
              "panel.indent_guide" = "#0000000c";
              "panel.indent_guide_active" = "#0000001a";
              "panel.indent_guide_hover" = "#00000014";
              players = [
                {
                  background = "#0e0e12";
                  cursor = "#0e0e12";
                  selection = "#0e0e1226";
                }
                {
                  background = "#d1004f";
                  cursor = "#d1004f";
                  selection = "#d1004f26";
                }
                {
                  background = "#00862b";
                  cursor = "#00862b";
                  selection = "#00862b26";
                }
                {
                  background = "#e05a00";
                  cursor = "#e05a00";
                  selection = "#e05a0026";
                }
                {
                  background = "#b58900";
                  cursor = "#b58900";
                  selection = "#b5890026";
                }
                {
                  background = "#5a1fe0";
                  cursor = "#5a1fe0";
                  selection = "#5a1fe026";
                }
                {
                  background = "#0083b8";
                  cursor = "#0083b8";
                  selection = "#0083b826";
                }
              ];
              predictive = "#4f4c55";
              "scrollbar.thumb.background" = "#0000001f";
              "scrollbar.thumb.border" = "#00000014";
              "scrollbar.thumb.hover_background" = "#00000033";
              "scrollbar.track.background" = "#00000000";
              "scrollbar.track.border" = "#00000000";
              "search.match_background" = "#ffd24d66";
              "status_bar.background" = "#a4a4a410";
              "surface.background" = "#a4a4a410";
              syntax = {
                attribute = {
                  color = "#0083b8";
                  font_style = "italic";
                };
                boolean = {color = "#5a1fe0";};
                comment = {
                  color = "#66666d";
                  font_style = "italic";
                };
                "comment.doc" = {
                  color = "#66666d";
                  font_style = "italic";
                };
                constant = {color = "#5a1fe0";};
                constructor = {color = "#d1004f";};
                emphasis = {font_style = "italic";};
                "emphasis.strong" = {font_weight = 700;};
                function = {color = "#00862b";};
                keyword = {color = "#d1004f";};
                label = {color = "#00862b";};
                link_text = {color = "#d1004f";};
                link_uri = {color = "#00862b";};
                number = {color = "#5a1fe0";};
                operator = {color = "#454b57";};
                preproc = {color = "#5a1fe0";};
                property = {color = "#008f99";};
                punctuation = {color = "#454b57";};
                "punctuation.bracket" = {color = "#454b57";};
                "punctuation.delimiter" = {color = "#454b57";};
                "punctuation.list_marker" = {color = "#454b57";};
                "punctuation.special" = {color = "#454b57";};
                string = {color = "#3a9400";};
                "string.escape" = {color = "#0e0e12";};
                "string.regex" = {color = "#3a9400";};
                "string.special" = {color = "#e05a00";};
                "string.special.path" = {color = "#c27c00";};
                "string.special.symbol" = {color = "#e05a00";};
                tag = {color = "#d1004f";};
                "text.literal" = {color = "#3a9400";};
                title = {color = "#b58900";};
                type = {color = "#0083b8";};
                variable = {color = "#0a4bf0";};
                "variable.member" = {color = "#008f99";};
                "variable.parameter" = {color = "#e0161b";};
                "variable.special" = {
                  color = "#3e3c44";
                  font_style = "italic";
                };
              };
              "tab.active_background" = "#0000000f";
              "tab.inactive_background" = "#00000000";
              "tab_bar.background" = "#00000000";
              "terminal.ansi.black" = "#0e0e12";
              "terminal.ansi.blue" = "#0a4bf0";
              "terminal.ansi.bright_black" = "#4f4c55";
              "terminal.ansi.bright_blue" = "#4673e0";
              "terminal.ansi.bright_cyan" = "#1194ad";
              "terminal.ansi.bright_green" = "#2fa34f";
              "terminal.ansi.bright_magenta" = "#8068dc";
              "terminal.ansi.bright_red" = "#e04f80";
              "terminal.ansi.bright_white" = "#2e2c33";
              "terminal.ansi.bright_yellow" = "#b38f00";
              "terminal.ansi.cyan" = "#0083b8";
              "terminal.ansi.green" = "#00862b";
              "terminal.ansi.magenta" = "#5a1fe0";
              "terminal.ansi.red" = "#d1004f";
              "terminal.ansi.white" = "#6a6770";
              "terminal.ansi.yellow" = "#b58900";
              "terminal.background" = "#00000000";
              "terminal.foreground" = "#0e0e12";
              text = "#0e0e12";
              "text.accent" = "#0a4bf0";
              "text.muted" = "#4f4c55";
              "title_bar.background" = "#a4a4a410";
              "toolbar.background" = "#00000000";
              warning = "#e05a00";
              "warning.background" = "#d6d6dc";
              "warning.border" = "#b8b8c0";
            };
          }
        ];
      };
    };
  };
}
