import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppTranslations extends Translations {
  static Locale? get locale => const Locale("en", "US");
  static const fallbackLocale = Locale("en", "US");

  final Map<String, String> en;
  final Map<String, String> de;
  final Map<String, String> hu;
  final Map<String, String> fr;
  final Map<String, String> es;
  final Map<String, String> it;
  final Map<String, String> ru;
  final Map<String, String> uk;
  final Map<String, String> pl;
  final Map<String, String> pt;
  final Map<String, String> ro;
  final Map<String, String> cs;
  final Map<String, String> sk;
  final Map<String, String> sl;
  final Map<String, String> da;
  final Map<String, String> fi;
  final Map<String, String> sv;
  final Map<String, String> no;
  final Map<String, String> tr;
  final Map<String, String> ar;
  final Map<String, String> fa;
  final Map<String, String> he;
  final Map<String, String> hi;
  final Map<String, String> ja;
  final Map<String, String> ko;
  final Map<String, String> zh;
  final Map<String, String> th;
  final Map<String, String> vi;
  final Map<String, String> id;
  final Map<String, String> ms;
  final Map<String, String> tl;
  final Map<String, String> ta;
  final Map<String, String> te;
  final Map<String, String> ml;
  final Map<String, String> bn;
  final Map<String, String> kn;
  final Map<String, String> gu;
  final Map<String, String> mr;
  final Map<String, String> pa;
  final Map<String, String> ne;
  final Map<String, String> si;
  final Map<String, String> my;
  final Map<String, String> km;
  final Map<String, String> lo;
  final Map<String, String> ka;
  final Map<String, String> ky;
  final Map<String, String> uz;
  final Map<String, String> tt;
  final Map<String, String> az;
  final Map<String, String> hy;
  final Map<String, String> sq;
  final Map<String, String> bs;
  final Map<String, String> mk;
  final Map<String, String> sr;
  final Map<String, String> hr;
  final Map<String, String> et;
  final Map<String, String> lv;
  final Map<String, String> lt;
  final Map<String, String> be;
  final Map<String, String> el;
  final Map<String, String> bg;

  AppTranslations({
    required this.en,
    required this.de,
    required this.hu,
    required this.fr,
    required this.es,
    required this.it,
    required this.ru,
    required this.uk,
    required this.pl,
    required this.pt,
    required this.ro,
    required this.cs,
    required this.sk,
    required this.sl,
    required this.da,
    required this.fi,
    required this.sv,
    required this.no,
    required this.tr,
    required this.ar,
    required this.fa,
    required this.he,
    required this.hi,
    required this.ja,
    required this.ko,
    required this.zh,
    required this.th,
    required this.vi,
    required this.id,
    required this.ms,
    required this.tl,
    required this.ta,
    required this.te,
    required this.ml,
    required this.bn,
    required this.kn,
    required this.gu,
    required this.mr,
    required this.pa,
    required this.ne,
    required this.si,
    required this.my,
    required this.km,
    required this.lo,
    required this.ka,
    required this.ky,
    required this.uz,
    required this.tt,
    required this.az,
    required this.hy,
    required this.sq,
    required this.bs,
    required this.mk,
    required this.sr,
    required this.hr,
    required this.et,
    required this.lv,
    required this.lt,
    required this.be,
    required this.el,
    required this.bg,
  });

  static AppTranslations fromJson(dynamic json) {
    return AppTranslations(
      en: json["en"] != null ? Map<String, String>.from(json["en"]) : {},
      de: json["de"] != null ? Map<String, String>.from(json["de"]) : {},
      hu: json["hu"] != null ? Map<String, String>.from(json["hu"]) : {},
      fr: json["fr"] != null ? Map<String, String>.from(json["fr"]) : {},
      es: json["es"] != null ? Map<String, String>.from(json["es"]) : {},
      it: json["it"] != null ? Map<String, String>.from(json["it"]) : {},
      ru: json["ru"] != null ? Map<String, String>.from(json["ru"]) : {},
      uk: json["uk"] != null ? Map<String, String>.from(json["uk"]) : {},
      pl: json["pl"] != null ? Map<String, String>.from(json["pl"]) : {},
      pt: json["pt"] != null ? Map<String, String>.from(json["pt"]) : {},
      ro: json["ro"] != null ? Map<String, String>.from(json["ro"]) : {},
      cs: json["cs"] != null ? Map<String, String>.from(json["cs"]) : {},
      sk: json["sk"] != null ? Map<String, String>.from(json["sk"]) : {},
      sl: json["sl"] != null ? Map<String, String>.from(json["sl"]) : {},
      da: json["da"] != null ? Map<String, String>.from(json["da"]) : {},
      fi: json["fi"] != null ? Map<String, String>.from(json["fi"]) : {},
      sv: json["sv"] != null ? Map<String, String>.from(json["sv"]) : {},
      no: json["no"] != null ? Map<String, String>.from(json["no"]) : {},
      tr: json["tr"] != null ? Map<String, String>.from(json["tr"]) : {},
      ar: json["ar"] != null ? Map<String, String>.from(json["ar"]) : {},
      fa: json["fa"] != null ? Map<String, String>.from(json["fa"]) : {},
      he: json["he"] != null ? Map<String, String>.from(json["he"]) : {},
      hi: json["hi"] != null ? Map<String, String>.from(json["hi"]) : {},
      ja: json["ja"] != null ? Map<String, String>.from(json["ja"]) : {},
      ko: json["ko"] != null ? Map<String, String>.from(json["ko"]) : {},
      zh: json["zh"] != null ? Map<String, String>.from(json["zh"]) : {},
      th: json["th"] != null ? Map<String, String>.from(json["th"]) : {},
      vi: json["vi"] != null ? Map<String, String>.from(json["vi"]) : {},
      id: json["id"] != null ? Map<String, String>.from(json["id"]) : {},
      ms: json["ms"] != null ? Map<String, String>.from(json["ms"]) : {},
      tl: json["tl"] != null ? Map<String, String>.from(json["tl"]) : {},
      ta: json["ta"] != null ? Map<String, String>.from(json["ta"]) : {},
      te: json["te"] != null ? Map<String, String>.from(json["te"]) : {},
      ml: json["ml"] != null ? Map<String, String>.from(json["ml"]) : {},
      bn: json["bn"] != null ? Map<String, String>.from(json["bn"]) : {},
      kn: json["kn"] != null ? Map<String, String>.from(json["kn"]) : {},
      gu: json["gu"] != null ? Map<String, String>.from(json["gu"]) : {},
      mr: json["mr"] != null ? Map<String, String>.from(json["mr"]) : {},
      pa: json["pa"] != null ? Map<String, String>.from(json["pa"]) : {},
      ne: json["ne"] != null ? Map<String, String>.from(json["ne"]) : {},
      si: json["si"] != null ? Map<String, String>.from(json["si"]) : {},
      my: json["my"] != null ? Map<String, String>.from(json["my"]) : {},
      km: json["km"] != null ? Map<String, String>.from(json["km"]) : {},
      lo: json["lo"] != null ? Map<String, String>.from(json["lo"]) : {},
      ka: json["ka"] != null ? Map<String, String>.from(json["ka"]) : {},
      ky: json["ky"] != null ? Map<String, String>.from(json["ky"]) : {},
      uz: json["uz"] != null ? Map<String, String>.from(json["uz"]) : {},
      tt: json["tt"] != null ? Map<String, String>.from(json["tt"]) : {},
      az: json["az"] != null ? Map<String, String>.from(json["az"]) : {},
      hy: json["hy"] != null ? Map<String, String>.from(json["hy"]) : {},
      sq: json["sq"] != null ? Map<String, String>.from(json["sq"]) : {},
      bs: json["bs"] != null ? Map<String, String>.from(json["bs"]) : {},
      mk: json["mk"] != null ? Map<String, String>.from(json["mk"]) : {},
      sr: json["sr"] != null ? Map<String, String>.from(json["sr"]) : {},
      hr: json["hr"] != null ? Map<String, String>.from(json["hr"]) : {},
      et: json["et"] != null ? Map<String, String>.from(json["et"]) : {},
      lv: json["lv"] != null ? Map<String, String>.from(json["lv"]) : {},
      lt: json["lt"] != null ? Map<String, String>.from(json["lt"]) : {},
      be: json["be"] != null ? Map<String, String>.from(json["be"]) : {},
      el: json["el"] != null ? Map<String, String>.from(json["el"]) : {},
      bg: json["bg"] != null ? Map<String, String>.from(json["bg"]) : {},
    );
  }

  @override
  Map<String, Map<String, String>> get keys => {
        "en": en,
        "de": de,
        "hu": hu,
        "fr": fr,
        "es": es,
        "it": it,
        "ru": ru,
        "uk": uk,
        "pl": pl,
        "pt": pt,
        "ro": ro,
        "cs": cs,
        "sk": sk,
        "sl": sl,
        "da": da,
        "fi": fi,
        "sv": sv,
        "no": no,
        "tr": tr,
        "ar": ar,
        "fa": fa,
        "he": he,
        "hi": hi,
        "ja": ja,
        "ko": ko,
        "zh": zh,
        "th": th,
        "vi": vi,
        "id": id,
        "ms": ms,
        "tl": tl,
        "ta": ta,
        "te": te,
        "ml": ml,
        "bn": bn,
        "kn": kn,
        "gu": gu,
        "mr": mr,
        "pa": pa,
        "ne": ne,
        "si": si,
        "my": my,
        "km": km,
        "lo": lo,
        "ka": ka,
        "ky": ky,
        "uz": uz,
        "tt": tt,
        "az": az,
        "hy": hy,
        "sq": sq,
        "bs": bs,
        "mk": mk,
        "sr": sr,
        "hr": hr,
        "et": et,
        "lv": lv,
        "lt": lt,
        "be": be,
        "el": el,
        "bg": bg,
      };
}
