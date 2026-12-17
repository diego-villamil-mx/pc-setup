#!/usr/bin/env bash
# dotlink: link files between $HOME and pc-setup/my-pc/home
#
#   dotlink link [-f] <path>...         repo -> home (-f replaces)
#   dotlink adopt <path>...             home -> repo, and link 
#   dotlink release [--discard] <path>... 
# 
# Paths are resolved to be relative to the above locations. 

set -euo pipefail
here=$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")
rhome=$(realpath "$here/../../my-pc/home")

# --- Helpers
usage() {
    echo "usage: dotlink link [-f] <path>..."
    echo "       dotlink adopt <path>..."
    echo "       dotlink release [--discard] <path>..."
}

# to_rel <path>: turn a path in the repo's home or in $HOME into a path relative to home
to_rel() {
    local abs
    abs=$(realpath --no-symlinks --canonicalize-missing "$1")

    if [[ $abs == "$rhome"/* ]]; then
        echo "${abs#"$rhome"/}"
    elif [[ $abs == "$HOME"/* ]]; then
        echo "${abs#"$HOME"/}"
    else
        echo "outside home: $1" >&2
        return 1
    fi
}

# files_under <root> <rel>
#   list files in root/rel as relative to root
#   if rel is single file, just print it
files_under() {
    local root=$1
    local rel=$2
    if [[ -d $root/$rel ]]; then 
        cd "$root"
        find "$rel" -type f -or -type l
        cd - > /dev/null
    else 
        echo "$rel"
    fi
}

# link_one <rel> <force>
link_one() {
    local from=$rhome/$1 
    local to=$HOME/$1
    if [[ ! -e $from && ! -L $from ]]; then
        echo "missing: $1  (not in repo)"
        return
    fi
    # pointing to repo, do nothing (weird case)
    if [[ -L $to && $(readlink "$to") == "$from" ]]; then
        echo "ok:      $1"
        return
    fi
    # something else, only replace it with -f
    if [[ -e $to || -L $to ]] && [[ $2 != true ]]; then
        echo "exists:  $1  (use -f to replace)"
        return
    fi
    mkdir -p "$(dirname "$to")"
    ln -sfn "$from" "$to"
    echo "linked:  $1"
}

# adopt_one <rel>
adopt_one() {
    local from=$HOME/$1
    local to=$rhome/$1
    if [[ -L $from ]]; then
        echo "skip:    $1 (already a link)"
        return 
    fi
    if [[ -e $to ]]; then
        echo "exists:   $rel (already in repo)"
        return
    fi
    mkdir -p "$(dirname "$to")"
    mv "$from" "$to"
    link_one "$1" false
} 

# release_one <rel> <discard>: remove the link and move the file back from the repo to home
release_one() {
    local link=$HOME/$1
    local file=$rhome/$1
    if [[ ! -L $link ]] || [[ $(readlink "$link") != "$file" ]]; then
        echo "skip:    $rel  (not linked to repo)"
        return
    fi
    rm "$link"
    if [[ $2 == true ]]; then 
        mv "$file" "$link"
        echo "released (moved): $1"
    else
        cp -p "$file" "$link"
        echo "released (copied): $1"
    fi
}


# --- Main
if [[ $# -eq 0 ]]; then
    usage
    exit 1
fi

cmd=$1
shift
force=false
discard=false
while [[ $# -gt 0 ]] && [[ $1 == -* ]]; do
    case $1 in
    -f)        force=true ;;
    --discard) discard=true ;;
    *)
        echo "unknown option: $1"
        exit 1 ;;
    esac
    shift
done

case $cmd in 
link)
    for arg in "$@"; do
        rel=$(to_rel "$arg") || continue
        for file in $(files_under "$rhome" "$rel"); do
            link_one "$file" "$force"
        done
    done ;;
adopt)
    for arg in "$@"; do
        rel=$(to_rel "$arg") || continue
        for file in $(files_under "$HOME" "$rel"); do
            adopt_one "$file"
        done
    done ;;
release)
    for arg in "$@"; do
        rel=$(to_rel "$arg") || continue
        for file in $(files_under "$rhome" "$rel"); do
            release_one "$file" "$discard"
        done
    done ;;
*)
    usage
    exit 1 ;;
esac

# --- Recall:
# $# is number of arguments
# $1 $2 ... are the arguments themselves
# $@ all of them




