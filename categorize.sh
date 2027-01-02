#!/usr/bin/env bash
# Move wallpapers into the personal/ and professional/ folders.
#
# Usage:
#   ./categorize.sh                         # categorize all known root-level files
#   ./categorize.sh professional FILE...    # move specific file(s) into a category
#   ./categorize.sh personal FILE...

set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$root"

mkdir -p professional personal

declare -A categories=(
    # Professional: clean tech, science, space, and minimal graphic wallpapers
    ["a_group_of_old_computer_equipment.png"]="professional"
    ["all_your_problems.jpg"]="professional"
    ["alpha_centauri.png"]="professional"
    ["atari.jpg"]="professional"
    ["camera.png"]="professional"
    ["commit_less.jpg"]="professional"
    ["cpu.webp"]="professional"
    ["earth_moon.png"]="professional"
    ["earth.png"]="professional"
    ["morse_SOS.png"]="professional"
    ["neovim.png"]="professional"
    ["nix.png"]="professional"
    ["phi.png"]="professional"
    ["planets_atom.jpg"]="professional"
    ["planets_shadow.png"]="professional"
    ["quantum.jpeg"]="professional"
    ["relativity.png"]="professional"
    ["sans_paradox.jpeg"]="professional"
    ["solar_system_solarized.png"]="professional"
    ["systems.jpg"]="professional"
    ["tv_severance_lumon_black.png"]="professional"

    # Personal: fandom, character art, occult/spiritual, political, and memes
    ["artotzka.png"]="personal"
    ["big_brother_is_watching_you.png"]="personal"
    ["chakras.png"]="personal"
    ["chaos_ascii.png"]="personal"
    ["CHAOS.png"]="personal"
    ["cybermen.png"]="personal"
    ["david_cameras.jpg"]="personal"
    ["doorman.png"]="personal"
    ["dora_innocence.png"]="personal"
    ["ENA.png"]="personal"
    ["esoteric.jpg"]="personal"
    ["girl_countdown.png"]="personal"
    ["girl_mechanic.png"]="personal"
    ["GI_Robot_in_jail.png"]="personal"
    ["GI_Robot.jpg"]="personal"
    ["hatsune_bill.png"]="personal"
    ["heart.png"]="personal"
    ["hidden_king.webp"]="personal"
    ["hope?.png"]="personal"
    ["idkhow.png"]="personal"
    ["LDR.png"]="personal"
    ["lesbian_tlt.jpg"]="personal"
    ["lord_of_mysteries.png"]="personal"
    ["nord-chainsaw.png"]="personal"
    ["qabalah.png"]="personal"
    ["salomon_deadlock.png"]="personal"
    ["serial_experiments_lain.png"]="personal"
    ["siames.png"]="personal"
    ["sisyphus.webp"]="personal"
    ["su_hand.png"]="personal"
    ["tardis_purple.jpg"]="personal"
    ["tarot.jpg"]="personal"
    ["tva_jene_yeo.jpg"]="personal"
    ["TVA.png"]="personal"
    ["ultrakill-red-1.jpg"]="personal"
    ["viktor_mage.png"]="personal"
    ["volition_disco_elysium.png"]="personal"
    ["vox_resist.png"]="personal"
    ["wow.png"]="personal"
    ["zima_blue.png"]="personal"
)

if [[ $# -gt 0 ]]; then
    category="$1"
    shift
    case "$category" in
        professional|personal) ;;
        *)
            echo "Usage: $0 [professional|personal FILE...]" >&2
            exit 1
            ;;
    esac
    for file in "$@"; do
        if [[ ! -f "$file" ]]; then
            echo "Not found: $file" >&2
            continue
        fi
        target="$category/$(basename -- "$file")"
        if [[ -e "$target" ]]; then
            echo "Already exists, skipping: $target" >&2
            continue
        fi
        mv -- "$file" "$target"
        echo "$file -> $target"
    done
    exit 0
fi

for file in "${!categories[@]}"; do
    category="${categories[$file]}"
    target="$category/$file"
    if [[ -e "$target" ]]; then
        continue
    fi
    if [[ -f "$file" ]]; then
        mv -- "$file" "$target"
        echo "$file -> $target"
    fi
done
