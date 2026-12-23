# TODO: Remove this overlay once nixpkgs ships xwayland-satellite with PR #582 (0.8.4+).
# 0.8.3 panics on ConfigureWindow with 0x0 dims when a 1x1 Steam popup is
# scaled by output scale < 1 (eDP-1 scale 0.9), killing Xwayland and Steam.
# https://github.com/Supreeeme/xwayland-satellite/issues/585
final: prev: {
  xwayland-satellite = prev.xwayland-satellite.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./xwayland-satellite-clamp-dims.patch ];
  });
}
