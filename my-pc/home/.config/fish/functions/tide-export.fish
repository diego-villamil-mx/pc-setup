function tide-export --description "Save Tide settings to pc-setup"
    set --local file ~/Code/Repos/my-repos/pc-setup/src/fish/tide-settings.fish
    set -U --long | string match 'tide_*' | string replace -r '^' 'set -U ' > $file
end