function tide-export --description "Save Tide settings to pc-setup"
    set --local here (path dirname (path resolve (status filename)))
    set --local file (path normalize $here/../tide-settings.fish)

    set -U --long | string match 'tide_*' | string replace -r '^' 'set -U ' > $file
    echo "saved: $file"
end