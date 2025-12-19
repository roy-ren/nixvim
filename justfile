default:
  @just --list

############################# MAIN ################################
# update all flakes
[group('main')]
update:
  nix flake update

############################# DEV ################################
# nix repl --show-trace --verbose
[group('dev')]
repl:
  nix repl --show-trace --verbose

# nix flake check
[group('dev')]
check:
  nix flake check --all-systems --show-trace --verbose

# nix develop
[group('dev')]
dev:
  nix develop

# nix flake show
[group('dev')]
show:
  nix flake show --all-systems --show-trace --verbose
