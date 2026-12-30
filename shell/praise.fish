function praise --description "Run a command, get validated"
    if test (count $argv) -eq 0
        praise-say empty
        return 0
    end
    $argv
    set -l code $status
    praise-say $code
    return $code
end
