{ pkgs }:

let
  iceData = "${pkgs.rime-ice}/share/rime-data";
  iceFiles = [
    "rime_ice_suggestion.yaml"
    "double_pinyin_flypy.schema.yaml"
    "symbols_caps_v.yaml"
    "cn_dicts/8105.dict.yaml"
    "cn_dicts/41448.dict.yaml"
    "cn_dicts/base.dict.yaml"
    "cn_dicts/ext.dict.yaml"
    "cn_dicts/tencent.dict.yaml"
    "cn_dicts/others.dict.yaml"
    "melt_eng.schema.yaml"
    "melt_eng.dict.yaml"
    "en_dicts/en.dict.yaml"
    "en_dicts/en_ext.dict.yaml"
    "en_dicts/cn_en_flypy.txt"
    "radical_pinyin.schema.yaml"
    "radical_pinyin.dict.yaml"
    "opencc/emoji.json"
    "opencc/emoji.txt"
    "opencc/others.txt"

    # Flypy processors, translators, filters and their data dependencies.
    "lua/autocap_filter.lua"
    "lua/calc_translator.lua"
    "lua/convert_ar_num_to_zh.lua"
    "lua/corrector.lua"
    "lua/date_translator.lua"
    "lua/force_gc.lua"
    "lua/lunar.db"
    "lua/lunar.lua"
    "lua/number_translator.lua"
    "lua/pin_cand_filter.lua"
    "lua/reduce_english_filter.lua"
    "lua/search.lua"
    "lua/select_character.lua"
    "lua/unicode.lua"
    "lua/uuid.lua"
  ];
in
{
  # Enable Ice's extended character table after 8105 so common readings keep their weights.
  "rime_ice.dict.yaml" = pkgs.runCommandLocal "rime_ice.dict.yaml" { } ''
    substitute ${iceData}/rime_ice.dict.yaml "$out" \
      --replace-fail '# - cn_dicts/41448' '- cn_dicts/41448'
  '';
  "default.custom.yaml" = ../../config/rime/default.custom.yaml;
  "double_pinyin_flypy.custom.yaml" = ../../config/rime/double_pinyin_flypy.custom.yaml;
  "melt_eng.custom.yaml" = ../../config/rime/melt_eng.custom.yaml;
  "radical_pinyin.custom.yaml" = ../../config/rime/radical_pinyin.custom.yaml;
}
// pkgs.lib.genAttrs iceFiles (name: "${iceData}/${name}")
