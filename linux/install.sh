#!/usr/bin/env bash
# Installe la disposition "French (iooK)" pour l'utilisateur courant uniquement.
# Aucun fichier système modifié : survit aux mises à jour de xkeyboard-config et aux upgrades Fedora.
# Lu par libxkbcommon / libxkbregistry (GNOME, niri, Sway, KDE sous Wayland).

set -o errexit -o nounset -o pipefail

XKB_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/xkb"
MODE=${1:-install}

if [[ $MODE == "uninstall" ]]; then
  rm -f "$XKB_DIR/symbols/iook"
  rm -f "$XKB_DIR/rules/evdev.xml"
  echo "Uninstall done. Déconnecte-toi / reconnecte-toi pour appliquer."
  exit 0
fi

mkdir -p "$XKB_DIR/symbols" "$XKB_DIR/rules"

cat >"$XKB_DIR/rules/evdev.xml" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE xkbConfigRegistry SYSTEM "xkb.dtd">
<xkbConfigRegistry version="1.1">
  <layoutList>
    <layout>
      <configItem>
        <name>iook</name>
        <shortDescription>fr</shortDescription>
        <description>French (iooK)</description>
        <languageList>
          <iso639Id>fra</iso639Id>
        </languageList>
      </configItem>
    </layout>
  </layoutList>
</xkbConfigRegistry>
EOF

cat >"$XKB_DIR/symbols/iook" <<'EOF'
// ╔═════════════════╗
// ║           Shift ║
// ║ Shift     AltGr ║
// ║        ╬        ║
// ║                 ║
// ║ Sans      AltGr ║
// ╚═════════════════╝

// ┌─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┬─────┲━━━━━━━━━┓
// │ #   │ 1   │ 2   │ 3   │ 4   │ 5   │ 6   │ 7   │ 8   │ 9   │ 0   │     │ _   ┃    ⌫    ┃
// │ @   │ &   │ é ~ │ " ¨ │ ' ^ │ %   │ |   │ è ` │ ù   │ ç   │ à   │ °   │ -   ┃         ┃
// ┢━━━━━┷━┱───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┴─┬───┺━┳━━━━━━━┫
// ┃ Tab   ┃ A   │ Z   │ E   │ R   │ T   │ Y   │ U   │ I   │ O Œ │ P ∏ │ \   │ * ¥ ┃       ┃
// ┃ ↹     ┃ a   │ z « │ e € │ r » │ t   │ y   │ u   │ i   │ o œ │ p π │ /   │ $ £ ┃   ⏎   ┃
// ┣━━━━━━━┻┱────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┴┬────┺┓      ┃
// ┃ Maj    ┃ Q   │ S   │ D   │ F   │ G   │ H   │ J   │ K   │ L   │ M   │ {   │ }   ┃      ┃
// ┃ ⇬      ┃ q   │ s   │ d   │ f   │ g   │ h   │ j   │ k   │ l   │ m   │ ( [ │ ) ] ┃      ┃
// ┣━━━━━━━┳┹────┬┴────┬┴────┬┴────┬┴────┬┴────┬┴────┬┴────┬┴────┬┴────┬┴────┲┷━━━━━┻━━━━━━┫
// ┃ Shift ┃ > ≥ │ W   │ X   │ C   │ V   │ B   │ N   │ ?   │ .   │ !   │ + ± ┃    Shift    ┃
// ┃ ⇧     ┃ < ≤ │ w   │ x   │ c   │ v   │ b   │ n   │ ,   │ ;   │ :   │ = ≠ ┃    ⇧        ┃
// ┣━━━━━━━╋━━━━━┷━┳━━━┷━━━┱─┴─────┴─────┴─────┴─────┴─────┴───┲━┷━━━━━╈━━━━━┻━┳━━━━━━━┳━━━┛
// ┃ Ctrl  ┃       ┃       ┃ ␣         Espace fine insécable ⍽ ┃ AltGr ┃       ┃ Ctrl  ┃
// ┃       ┃       ┃       ┃ ␣ Espace       Espace insécable ⍽ ┃       ┃       ┃       ┃
// ┗━━━━━━━┻━━━━━━━┻━━━━━━━┹───────────────────────────────────┺━━━━━━━┻━━━━━━━┻━━━━━━━┛

default partial alphanumeric_keys
xkb_symbols "basic" {

    name[Group1]= "French (iooK)";

    key <TLDE> { [ at,         numbersign                                 ] };

    key <AE01> { [ ampersand,  1,          dead_acute                     ] };
    key <AE02> { [ eacute,     2,          dead_tilde                     ] };
    key <AE03> { [ quotedbl,   3,          dead_diaeresis                 ] };
    key <AE04> { [ apostrophe, 4,          dead_circumflex                ] };
    key <AE05> { [ percent,    5                                          ] };
    key <AE06> { [ bar,        6                                          ] };
    key <AE07> { [ egrave,     7,          dead_grave                     ] };
    key <AE08> { [ ugrave,     8                                          ] };
    key <AE09> { [ ccedilla,   9                                          ] };
    key <AE10> { [ agrave,     0,          oslash,        Oslash          ] };
    key <AE11> { [ degree                                                 ] };
    key <AE12> { [ minus,      underscore, emdash,        endash          ] };

    key <BKSP> { [ BackSpace,  Delete                                     ] };

    // "oa"/"OA" (script d'origine) ne sont pas des keysyms valides : remplacés par å/Å
    key <AD01> { [ a,          A,          aring,         Aring           ] };
    key <AD02> { [ z,          Z,          guillemotleft                  ] };
    key <AD03> { [ e,          E,          EuroSign                       ] };
    key <AD04> { [ r,          R,          guillemotright                 ] };
    key <AD05> { [ t,          T                                          ] };
    key <AD06> { [ y,          Y                                          ] };
    key <AD07> { [ u,          U                                          ] };
    key <AD08> { [ i,          I                                          ] };
    key <AD09> { [ o,          O,          oe,            OE              ] };
    key <AD10> { [ p,          P,          Greek_pi,      Greek_PI        ] };
    key <AD11> { [ slash,      backslash                                  ] };
    key <AD12> { [ dollar,     asterisk,   sterling,      yen             ] };

    key <CAPS> { [ Caps_Lock                                              ] };

    key <AC01> { [ q,          Q                                          ] };
    key <AC02> { [ s,          S                                          ] };
    key <AC03> { [ d,          D                                          ] };
    key <AC04> { [ f,          F                                          ] };
    key <AC05> { [ g,          G                                          ] };
    key <AC06> { [ h,          H                                          ] };
    key <AC07> { [ j,          J                                          ] };
    key <AC08> { [ k,          K                                          ] };
    key <AC09> { [ l,          L                                          ] };
    key <AC10> { [ m,          M                                          ] };
    key <AC11> { [ parenleft,  braceleft,  bracketleft                    ] };
    key <BKSL> { [ parenright, braceright, bracketright                   ] };

    key <LSGT> { [ less,       greater                                    ] };

    key <AB01> { [ w,          W                                          ] };
    key <AB02> { [ x,          X                                          ] };
    key <AB03> { [ c,          C                                          ] };
    key <AB04> { [ v,          V                                          ] };
    key <AB05> { [ b,          B                                          ] };
    key <AB06> { [ n,          N                                          ] };
    key <AB07> { [ comma,      question,   infinity,      questiondown    ] };
    key <AB08> { [ semicolon,  period,     ellipsis,      periodcentered  ] };
    key <AB09> { [ colon,      exclam,     division,      backslash       ] };
    key <AB10> { [ equal,      plus,       notequal,      plusminus       ] };

    key <SPCE> { [ space,      space,      nobreakspace,  U202F           ] };

    key <KPDL> { [ comma,      KP_Decimal                                 ] };

    include "level3(ralt_switch)"
};
EOF

echo "Install done: $XKB_DIR"
echo "Test : xkbcli compile-keymap --layout iook >/dev/null && echo OK"
echo "Puis déconnecte-toi / reconnecte-toi."
