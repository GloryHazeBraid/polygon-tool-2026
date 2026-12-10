"""Named sample presets. Values are examples for the write-up."""

PRESETS = {
    'Aim notes': 'Preset Aim notes on the Polygon page.',
    'OUTLINE': 'Polygon entry called OUTLINE.',
    'Loadout Notes jm4': 'Preset Loadout Notes jm4 on the Polygon page.',
}


def names():
    return list(PRESETS)


def get(name):
    return PRESETS[name]
# zvth-74ee
