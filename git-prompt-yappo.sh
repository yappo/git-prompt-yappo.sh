#!/usr/bin/env zsh

yappo_repo_path() {
    local root repo rel
    local -a parts

    root=$(git rev-parse --show-toplevel 2>/dev/null) || {
        print -r -- "%~"
        return
    }

    repo=${root:t}

    if [[ "$PWD" == "$root" ]]; then
        print -r -- "[$repo]"
        return
    fi

    rel="${PWD#$root/}"
    parts=(${(s:/:)rel})

    case ${#parts} in
        1)
            print -r -- "[$repo:${parts[1]}]"
            ;;
        2)
            print -r -- "[$repo:${parts[1]}/${parts[2]}]"
            ;;
        3)
            print -r -- "[$repo:${parts[2]}/${parts[3]}]"
            ;;
        *)
            print -r -- "[$repo:.../${parts[-2]}/${parts[-1]}]"
            ;;
    esac
}

yappo_git_branch() {
    type __git_ps1 >/dev/null 2>&1 || return

    __git_ps1 " (%s)"
}

yappo_prompt() {
    print -r -- "%F{cyan}$(yappo_repo_path)%f%F{red}$(yappo_git_branch)%f"
}

# Usage:
#
# ... setup git-prompt.sh code
# source ~/.zsh/git-prompt-yappo.sh
# setopt PROMPT_SUBST
# PS1='$(yappo_prompt)\$ '
