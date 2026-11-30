# vim: ft=bash
# =============================================================================
# Autostart Hyprland session.
# =============================================================================

command -v start-hyprland >&/dev/null \
  && [[ -z $HYPRLAND_INSTANCE_SIGNATURE ]] \
  && start-hyprland
