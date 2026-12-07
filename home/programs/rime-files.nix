{ inputs, pkgs }:

let
  iceData = "${pkgs.rime-ice}/share/rime-data";
  iceFiles = [
    "rime_ice.dict.yaml"
    "cn_dicts/8105.dict.yaml"
    "cn_dicts/base.dict.yaml"
    "cn_dicts/ext.dict.yaml"
    "cn_dicts/tencent.dict.yaml"
    "cn_dicts/others.dict.yaml"
    "opencc/emoji.json"
    "opencc/emoji.txt"
    "opencc/others.txt"
  ];
in
{
  "default.custom.yaml" = ../../config/rime/default.custom.yaml;
  "double_pinyin_flypy.schema.yaml" = ../../config/rime/double_pinyin_flypy.schema.yaml;
  "double_pinyin_flypy.custom.yaml" = ../../config/rime/double_pinyin_flypy.custom.yaml;
  "emoji_suggestion.yaml" = "${inputs.rime-emoji}/emoji_suggestion.yaml";
}
// pkgs.lib.genAttrs iceFiles (name: "${iceData}/${name}")
