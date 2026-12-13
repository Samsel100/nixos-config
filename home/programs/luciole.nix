{ inputs, ... }:
{
  programs.luciole = {
    enable = true;
    settings = {
      browser = {
        show_hidden = true;
        always_show_tab_bar = false;
        corner_radius_scale = 2.0;
        grid_icon_size = 128;
        terminal_command = "kitty";
        typing_mode = "typeahead";
        view_mode = "grid";
      };
    };
  };

  xdg.configFile."luciole/colors.toml".text = ''
    [colors]
    primary = "#89b4fa"
    on_primary = "#1e1e2e"
    primary_container = "#313244"
    on_primary_container = "#89b4fa"

    secondary = "#b4befe"
    on_secondary = "#1e1e2e"
    secondary_container = "#313244"
    on_secondary_container = "#b4befe"

    tertiary = "#cba6f7"
    on_tertiary = "#1e1e2e"
    tertiary_container = "#313244"
    on_tertiary_container = "#cba6f7"

    error = "#f38ba8"
    on_error = "#1e1e2e"
    error_container = "#313244"
    on_error_container = "#f38ba8"

    surface = "#1e1e2e"
    on_surface = "#cdd6f4"
    on_surface_variant = "#a6adc8"

    surface_container_low = "#181825"
    surface_container = "#181825"
    surface_container_high = "#1e1e2e"
    surface_container_highest = "#1e1e2e"

    outline_variant = "#313244"
    shadow = "#000000"
    scrim = "#000000"

    hover = "#313244"
    on_hover = "#cdd6f4"
  '';
}