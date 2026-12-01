{ pkgs ? import <nixpkgs> {} }:

# revisa si el dibujo si cambia la versión de swaylock
assert pkgs.swaylock.version == "1.8.5" ||
  throw "El logo de nyanix necesita reisarse para esta versión de swaylock";

pkgs.swaylock.overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    ${pkgs.python3}/bin/python3 - <<'PY'
from pathlib import Path

path = Path("render.c")
source = path.read_text()

# reemplazar solo el dibujo
# los marcadores aparecen una sola vez?

def replace_block(start, end, replacement):
    global source
    if source.count(start) != 1 or source.count(end) != 1:
        raise SystemExit("nyanix: no se encontró el dibujo esperado")
    first = source.index(start)
    last = source.index(end)
    if first >= last:
        raise SystemExit("nyanix: orden inesperado en render.c")
    source = source[:first] + replacement + source[last:]

# nixos logo: simon frankau y tim cuthbertson
# https://github.com/NixOS/nixos-artwork/blob/master/logo/nix-snowflake-colours.svg
# licencia: https://creativecommons.org/licenses/by/4.0/
# adaptación: coordenadas centradas, rotación regular y colores por estado
logo = """
        const double arm[][2] = {
            {-97.751, 5.412}, {24.446, 217.087},
            {-31.711, 217.614}, {-64.334, 160.744},
            {-97.191, 217.309}, {-125.093, 217.298},
            {-139.384, 192.608}, {-92.573, 112.118},
            {-125.803, 54.293},
        };
        const bool typing = state->input_state == INPUT_STATE_LETTER;
        const bool deleting = state->input_state == INPUT_STATE_BACKSPACE;
        const unsigned int active = state->highlight_start * 6 / 2048;

        cairo_save(cairo);
        cairo_translate(cairo, buffer_width / 2.0, buffer_diameter / 2.0);
        cairo_scale(cairo, buffer_diameter / 520.0, buffer_diameter / 520.0);

        for (unsigned int i = 0; i < 6; ++i) {
            cairo_save(cairo);
            cairo_rotate(cairo, i * M_PI / 3.0);
            cairo_new_path(cairo);
            cairo_move_to(cairo, arm[0][0], arm[0][1]);
            for (size_t j = 1; j < sizeof(arm) / sizeof(arm[0]); ++j) {
                cairo_line_to(cairo, arm[j][0], arm[j][1]);
            }
            cairo_close_path(cairo);

            if (i == active && (typing || deleting)) {
                const bool caps = state->xkb.caps_lock &&
                    state->args.show_caps_lock_indicator;
                uint32_t color = typing
                    ? (caps ? state->args.colors.caps_lock_key_highlight
                            : state->args.colors.key_highlight)
                    : (caps ? state->args.colors.caps_lock_bs_highlight
                            : state->args.colors.bs_highlight);
                cairo_set_source_u32(cairo, color);
            } else {
                set_color_for_state(cairo, state, i % 2
                    ? &state->args.colors.inside : &state->args.colors.ring);
            }
            cairo_fill(cairo);
            cairo_restore(cairo);
        }
        cairo_restore(cairo);

"""
replace_block("\t\t// Fill inner circle", "\t\t// Draw a message", logo)
replace_block("\t\t// Typing indicator: Highlight random part on keypress",
              "\t\t// display layout text separately",
              "\t\tcairo_set_line_width(cairo, 2.0 * surface->scale);\n\n")
path.write_text(source)
PY
  '';
})
