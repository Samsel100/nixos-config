{ pkgs, config, ... }:

{
  programs.noctalia = {
    enable = true;

    plugins = {
      sources = [
        {
          enabled = true;
          name = "Official";
          url = "https://github.com/noctalia-dev/official-plugins";
        }
        {
          enabled = true;
          name = "Community";
          url = "https://github.com/noctalia-dev/community-plugins";
        }
      ];

      states = {
        "nightwatch75/todo" = {
          enabled = true;
          sourceUrl = "https://github.com/noctalia-dev/community-plugins";
        };
      };
    };

    settings = {
      accessibility.ui_scale = 1.4;

      bar = {
        order = [ "default" "Side" ];

        Side = {
          auto_hide = true;
          center = [ "group:g1" "spacer_3" "clock" "spacer_2" "group:g2" ];
          enabled = true;
          end = [ ];
          font_weight = 800;
          margin_ends = 0;
          position = "left";
          reserve_space = false;
          scale = 1.5;
          shadow = false;
          show_on_workspace_switch = false;
          start = [ ];
          thickness = 40;

          capsule_group = [
            {
              enabled = true;
              fill = "outline";
              id = "g1";
              members = [ "session" "settings" ];
              opacity = 1.0;
              padding = 6.0;
            }
            {
              enabled = true;
              fill = "outline";
              id = "g2";
              members = [ "notifications" "clipboard" "todo_2" ];
              opacity = 1.0;
              padding = 6.0;
            }
          ];
        };

        default = {
          capsule_fill = "outline";
          center = [ "workspaces" ];
          end = [ "cpu" "ram" "battery" ];
          font_family = "JetBrainsMono Nerd Font Mono";
          margin_ends = 0;
          radius_top_left = 0;
          radius_top_right = 0;
          scale = 1.25;
          shadow = false;
          start = [ "text_2" "active_window" ];
          thickness = 40;
          widget_spacing = 32;
        };
      };

      brightness = {
        enable_ddcutil = true;
        minimum_brightness = 0.05;
      };

      control_center.sidebar_section = "none";

      desktop_widgets = {
        schema_version = 2;
        widget_order = [ "desktop-widget-0000000000000001" ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget."desktop-widget-0000000000000001" = {
          box_height = 144.0;
          box_width = 320.0;
          cx = 3568.0;
          cy = 1968.0;
          output = "HDMI-A-1";
          rotation = 0.0;
          type = "clock";
        };
      };

      dock = {
        background_opacity = 1.0;
        enabled = true;
        reserve_space = false;
        shadow = false;
        smart_auto_hide = true;
      };

      location.address = "Gouda, Netherlands";

      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [
          "lockscreen-login-box@eDP-1"
          "lockscreen-login-box@HDMI-A-1"
        ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget = {
          "lockscreen-login-box@HDMI-A-1" = {
            box_height = 229.0;
            box_width = 810.0;
            cx = 1920.0;
            cy = 1961.5;
            output = "HDMI-A-1";
            rotation = 0.0;
            type = "login_box";

            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_weather = true;
            };
          };

          "lockscreen-login-box@eDP-1" = {
            box_height = 229.0;
            box_width = 810.0;
            cx = 960.0;
            cy = 1001.5;
            output = "eDP-1";
            rotation = 0.0;
            type = "login_box";

            settings = {
              background_color = "surface_variant";
              background_opacity = 0.88;
              background_radius = 12.0;
              center_password_text = false;
              input_opacity = 1.0;
              input_radius = 6.0;
              layout = "regular";
              show_caps_lock = true;
              show_keyboard_layout = true;
              show_login_button = true;
              show_media = true;
              show_session_buttons = true;
              show_weather = true;
            };
          };
        };
      };

      shell = {
        avatar_path = "/home/sam/Downloads/nixos_logo_icon_170910.png";
        corner_radius_scale = 2.0;
        font_family = "JetBrainsMono Nerd Font Mono";
        popup_shadows = false;
        telemetry_enabled = true;

        panel = {
          clipboard_placement = "attached";
          open_near_click_clipboard = true;
          shadow = false;
        };

        shadow.alpha = 0.0;
      };

      theme = {
        builtin = "Tokyo-Night";
        community_palette = "Oxocarbon";
        mode = "dark";
        pure_black_dark = true;
        source = "builtin";
        wallpaper_scheme = "m3-content";
      };

      wallpaper = {
        directory = "/home/sam/Pictures/Wallpapers";
        enabled = true;

        default.path = "/home/sam/Pictures/Wallpapers/wp5134476.jpg";
        last.path = "/home/sam/Pictures/Wallpapers/wp5134476.jpg";
        monitors."HDMI-A-1".path = "/home/sam/Pictures/Wallpapers/wp5134476.jpg";
      };

      widget = {
        active_window = {
          display = "text_only";
          max_length = 271;
          title_scroll = "always";
        };

        cpu.display = "text";
        ram.display = "text";

        spacer_2.type = "spacer";
        spacer_3.type = "spacer";

        text_2 = {
          type = "text";
          text = "";
          scale = 2.5;

          actions.left = "panel-toggle control-center home";
        };

        todo_2.type = "nightwatch75/todo:todo";

        workspaces.scale = 1.2;
      };
    };
  };
}