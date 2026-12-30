function praise {
    if [ $# -eq 0 ]; then praise-say empty; return 0; fi
    "$@"
    local code=$?
    praise-say "$code"
    return "$code"
}
alias praise='praise '
