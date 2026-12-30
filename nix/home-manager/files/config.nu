let fish_completer = {|place|
    fish --command $"complete '--do-complete=($place.command | str replace --all "'" "\\'" | str join ' ')'"
    | from tsv --flexible --noheaders
    | rename value description
    | update value {|row|
      let value = $row.value
      let need_quote = ['\' ',' '[' ']' '(' ')' ' ' '\t' "'" '"' "`"] | any {$in in $value}
      if ($need_quote and ($value | path exists)) {
        let expanded_path = if ($value starts-with '~') {$value | path expand --no-symlink} else {$value}
        $'"($expanded_path | str replace --all "\"" "\\\"")"'
      } else {$value}
    }
}

let carapace_completer = {|place|
    carapace $place.command.0 nushell ...$place.command | from json
}


let external_completer = {|place|
    match $place.command.0 {
        git => $fish_completer
        _ => $carapace_completer
    } | do $in $place
}


$env.EDITOR = "hx"

$env.config = {
    show_banner: false
    buffer_editor: "hx"
    completions: {
        algorithm: "fuzzy"
        external: {
            enable: true
            completer: $external_completer
        }
    }
}
