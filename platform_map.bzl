load("@bazel_skylib//lib:sets.bzl", "sets")

_platform_map = {
    "alor": {
        "dtbo_list": [
            # keep sorted
            {"name": "alor-mtp-wcn786x-bt.dtbo"},
            {"name": "alor-peach-bt.dtbo"},
            {"name": "alor-wcn7750-bt.dtbo"},
        ],
    },
    "alor-interposer": {
        "dtbo_list": [
        ],
    },
    "art": {
        "binary_compatible_with": ["pebble", "artl", "arth", "coast"],
        "dtbo_list": [
            # keep sorted
            {"name": "art-fig-bt-uart.dtbo"},
            {"name": "art-fig-bt.dtbo"},
            {"name": "art-fig-pro-bt.dtbo"},
            {"name": "art-peach-bt.dtbo"},
        ],
    },
    "arth": {
        "dtbo_list": [
            # keep sorted
            {"name": "arth-fig-bt.dtbo"},
        ],
    },
    "artl": {
        "dtbo_list": [
        ],
    },
    "canoe": {
        "binary_compatible_with": ["alor", "alor-interposer"],
        "dtbo_list": [
            # keep sorted
            {"name": "canoe-cdp-kiwi-no-l6k.dtbo"},
            {"name": "canoe-cdp-peach-no-l6k.dtbo"},
            {"name": "canoe-kiwi-bt.dtbo"},
            {"name": "canoe-peach-bt.dtbo"},
            {"name": "canoe-wcn786x-bt.dtbo"},
            {"name": "canoe-wcn786x-no-l6k.dtbo"},
            {"name": "canoep-hdk-peach-bt.dtbo"},
        ],
    },
    "coast": {
        "dtbo_list": [
        ],
    },
    "kera": {
        "dtbo_list": [
            # keep sorted
            {"name": "kera-qca6750-bt.dtbo"},
            {"name": "kera-wcn7750-bt.dtbo"},
        ],
    },
    "khaje": {
        "dtbo_list": [
            # keep sorted
            {"name": "khaje-bt.dtbo"},
        ],
    },
    "lahaina": {
        "dtbo_list": [
            # keep sorted
            {"name": "yupik-wcn6750-bt.dtbo"},
        ],
    },
    "malabar": {
        "dtbo_list": [
            # keep sorted
            {"name": "malabar-bt.dtbo"},
        ],
    },
    "parrot-tuivm": {
        "dtbo_list": [
            # keep sorted
            {"name": "parrot-wcn3990-bt.dtbo"},
            {"name": "parrot-wcn6750-bt.dtbo"},
        ],
    },
    "pebble": {
        "dtbo_list": [
            # keep sorted
            {"name": "pebble-fig-bt.dtbo"},
            {"name": "pebble-kiwi-bt.dtbo"},
            {"name": "pebble-peach-bt.dtbo"},
            {"name": "pebble-wcn7750-bt.dtbo"},
        ],
    },
    "pikachu": {
        "dtbo_list": [
            # keep sorted
            {"name": "pikachu-wcn786x-bt.dtbo"},
        ],
    },
    "pineapple": {
        "dtbo_list": [
            # keep sorted
            {"name": "pineapple-kiwi-bt.dtbo"},
        ],
    },
    "ravelin": {
        "dtbo_list": [
            # keep sorted
            {"name": "ravelin-bt.dtbo"},
        ],
    },
    "seraph": {
        "dtbo_list": [
            # keep sorted
            {"name": "seraph-bt.dtbo"},
            {"name": "seraph-qar-bt.dtbo"},
        ],
    },
    "sun": {
        "binary_compatible_with": ["tuna"],
        "dtbo_list": [
            # keep sorted
            {"name": "sun-kiwi-bt-v8.dtbo"},
            {"name": "sun-kiwi-bt.dtbo"},
            {"name": "sun-peach-bt-v8.dtbo"},
            {"name": "sun-peach-bt.dtbo"},
            {"name": "sun-wcn786x-v8.dtbo"},
            {"name": "sunp-hdk-peach-bt-v8.dtbo"},
        ],
    },
    "tuna": {
        "dtbo_list": [
            # keep sorted
            {"name": "tuna-kiwi-bt.dtbo"},
            {"name": "tuna-wcn7750-bt.dtbo"},
            {"name": "tuna-wcn7750-no-L6K.dtbo"},
        ],
    },
    "x1e80100": {
        "dtbo_list": [
            # keep sorted
            {"name": "x1e80100-kiwi-bt.dtbo"},
        ],
    },
    "x1p42100": {
        "dtbo_list": [
            # keep sorted
            {"name": "x1p42100-kiwi-bt.dtbo"},
        ],
    },
}
_platform_map["parrot-oemvm"] = _platform_map["parrot-tuivm"]

def _get_dtb_lists(target, dt_overlay_supported):
    if not target in _platform_map:
        fail("{} not in device tree platform map!".format(target))

    ret = {
        "dtb_list": [],
        "dtbo_list": [],
    }

    for dtb_node in [target] + _platform_map[target].get("binary_compatible_with", []):
        ret["dtb_list"].extend(_platform_map[dtb_node].get("dtb_list", []))
        if dt_overlay_supported:
            ret["dtbo_list"].extend(_platform_map[dtb_node].get("dtbo_list", []))
        else:
            for dtb in _platform_map[dtb_node].get("dtb_list", []):
                dtb_base = dtb["name"].replace(".dtb", "")
                for dtbo in _platform_map[dtb_node].get("dtbo_list", []):
                    if not dtbo.get("apq", True) and dtb.get("apq", False):
                        continue

                    dtbo_base = dtbo["name"].replace(".dtbo", "")
                    ret["dtb_list"].append({"name": "{}-{}.dtb".format(dtb_base, dtbo_base)})

    return ret

def get_dtb_list(target, dt_overlay_supported = True):
    return [dtb["name"] for dtb in _get_dtb_lists(target, dt_overlay_supported).get("dtb_list", [])]

def get_dtbo_list(target, dt_overlay_supported = True):
    return [dtb["name"] for dtb in _get_dtb_lists(target, dt_overlay_supported).get("dtbo_list", [])]

def get_all_targets_list():
    return [t for t in _platform_map]

def get_dtbo_ids(target, dt_overlay_supported = True):
    ids = []
    for dtb_node in [target] + _platform_map[target].get("binary_compatible_with", []):
        for dtbo in _platform_map[dtb_node].get("dtbo_list", []):
            ids.append(dtbo.get("id", "0x00000000"))
    return ids
