if status is-interactive
  fish_config theme choose my
  set --global fish_key_bindings fish_vi_key_bindings

  # Enable colorized ls
  if test -f ~/.dircolors
    eval (dircolors -c ~/.dircolors | sed 's/> / /g')
  end

  if tty -s
    set -gx GPG_TTY (tty)
  end
end
