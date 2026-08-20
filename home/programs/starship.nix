{pkgs, ...}:

{
    programs.starship = {
    enable = true;
        enableZshIntegration = true;

        settings = {
            add_newline = false;

            # palette = "powerline";

            # palettes.powerline = {
            # dark = "#252733";
            # orange = "#ffb86c";
            # green = "#8be9a8";
            # cyan = "#8be9fd";
            # blue = "#8ca9ff";
            # pink = "#ffb8e8";
            # white = "#f8f8f2";
            # };

            # Left side
            format = ''
                [](fg:dark)\
                $username\
                [](fg:dark bg:orange)\
                $directory\
                [](fg:orange bg:green)\
                $git_branch\
                $git_status\
                [](fg:green bg:cyan)\
                $nix_shell\
                [](fg:cyan bg:blue)\
                $character
            '';

            # Right side
            right_format = ''
                [](fg:pink)\
                $time\
                [](fg:pink)
            '';

            username = {
                show_always = true;
                format = "[ $user ](bg:dark fg:white bold)";
            };

            directory = {
                format = "[ $path ](bg:orange fg:dark bold)";
                truncation_length = 3;
                truncate_to_repo = false;
            };

            git_branch = {
                format = "[ $symbol$branch ](bg:green fg:dark bold)";
                symbol = " ";
            };

            git_status = {
                format = "[$all_status$ahead_behind ](bg:green fg:dark bold)";
            };

            nix_shell = {
                format = "[  $name ](bg:cyan fg:dark bold)";
            };

            character = {
                success_symbol = "[ ❯ ](bg:blue fg:dark bold)";
                error_symbol = "[ ❯ ](bg:blue fg:red bold)";
            };

            time = {
                disabled = false;
                format = "[  $time ](bg:pink fg:dark bold)";
                time_format = "%H:%M";
            };
        };
    };
}