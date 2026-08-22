{ pkgs, ... }:

{
  gtk = {
    enable = true;

    theme = {
      package = pkgs.gnome-themes-extra;
      name = "Adwaita-dark";
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "JetBrainsMono Nerd Font";
      size = 10;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

  gtk3.extraCss = ''
    window,
    window.background,
    .background {
      background-color: #0b0b0b;
      background-image: none;
      color: #d8d8d8;
    }

    viewport,
    scrolledwindow,
    frame,
    box,
    grid,
    paned {
      background-color: #0b0b0b;
      background-image: none;
      color: #d8d8d8;
    }

    treeview,
    list,
    listview,
    row,
    .view {
      background-color: #0b0b0b;
      background-image: none;
      color: #d8d8d8;
    }

    .view:selected,
    row:selected,
    treeview:selected {
      background-color: #292929;
      color: #ffffff;
    }

    .sidebar,
    .sidebar .view {
      background-color: #0e0e0e;
      background-image: none;
      color: #d8d8d8;
    }

    button {
      background-image: none;
      box-shadow: none;
      background-color: #151515;
      border: 1px solid #252525;
      color: #d8d8d8;
    }

    button:hover {
      background-color: #1c1c1c;
    }

    button:active,
    button:checked {
      background-color: #252525;
    }

    entry,
    textview,
    textview text {
      background-color: #111111;
      background-image: none;
      color: #d8d8d8;
      border-color: #292929;
    }

    tooltip {
      background-color: #111111;
      background-image: none;
      color: #dddddd;
      border: 1px solid #292929;
    }

    .thunar .standard-view .view {
      background-color: #0b0b0b;
      color: #d8d8d8;
    }

    .thunar .sidebar .view {
      background-color: #0e0e0e;
      color: #d8d8d8;
    }

    .thunar .standard-view .view:selected {
      background-color: #292929;
      color: #ffffff;
    }

    .thunar .sidebar .view *:selected {
      background-color: #292929;
      color: #ffffff;
    }

    .thunar .view {
      background-image: none;
    }
  '';
  };
}