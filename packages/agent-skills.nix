{ pkgs, ... }:
let
  matt = pkgs.fetchFromGitHub {
    owner = "mattpocock";
    repo = "skills";
    tag = "v1.3.2";
    hash = "sha256-ej0ATi0BWaAx+83dBwgCQxr9J2L2qEwKhUIeIRJ03Go=";
  };

  local = ../files/agents/skills;
in
pkgs.runCommand "agent-skills" { } ''
  mkdir -p $out

  install_skill() {
    local skill=$1
    local name
    name=$(basename "$skill")

    if [ -e "$out/$name" ]; then
      echo "duplicate skill: $name" >&2
      exit 1
    fi

    cp -r "$skill" "$out/$name"
  }

  for skill in "${local}"/*; do
    if [ -f "$skill/SKILL.md" ]; then
      install_skill "$skill"
    fi
  done

  for category in engineering productivity; do
    for skill in "${matt}/skills/$category"/*; do
      case "$(basename "$skill")" in
        pr) continue ;;
      esac
      if [ -f "$skill/SKILL.md" ]; then
        install_skill "$skill"
      fi
    done
  done
''
