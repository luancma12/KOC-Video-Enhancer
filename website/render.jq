# Fills in the page template ($html) for one language.
#
# $lang     the language code
# $texts    the texts of the website in the language, website/i18n/<lang>.json
# $english  the English texts of the website, the fallback
# $app      the texts of the application in the language, lib/l10n/app_<lang>.arb
# $appEn    the English texts of the application, the fallback
# $all      website/i18n/languages.json, the languages and their names
# $vars     the other placeholders, and the release: version, date, dateText
def text($key): $texts[$key] // $english[$key] // error("no website text \($key)");
def apptext($key): ($app[$key] // $appEn[$key] // error("no application text \($key)")) | @html;
def path($code): if $code == "en" then "/" else "/\($code | ascii_downcase)/" end;
def site: "https://openvideoenhancer.org";

# Replaces {{<start>key}} with the value of f for every key in $keys. jq 1.7
# misplaces regular expression matches after multibyte characters, so the
# known keys are split and joined instead.
def fill($start; $keys; f):
  reduce ($keys[] | select(startswith("@") | not)) as $key
    (.; split("{{\($start)\($key)}}") | join($key | f));

($all[$lang].dir // "ltr") as $dir
  | (if $vars.version == "" then text("comingSoon") else $vars.version end) as $version
  | (if $vars.date == ""
    then text("firstReleaseSoon")
    else text("released")
      | split("{date}")
      | join("<time datetime=\"\($vars.date)\">\(if $lang == "en" then $vars.dateText else $vars.date end)</time>")
    end) as $details
  | ([$all | keys_unsorted[] as $code
    | "        <li><a href=\"\(path($code))\" hreflang=\"\($code)\" lang=\"\($code)\""
      + (if $all[$code].dir then " dir=\"\($all[$code].dir)\"" else "" end)
      + " data-language=\"\($code | ascii_downcase)\""
      + (if $code == $lang then " aria-current=\"page\"" else "" end)
      + ">\($all[$code].name | @html)</a></li>"]
   | join("\n")) as $links
  | ([$all | keys_unsorted[] as $code
    | "  <link rel=\"alternate\" hreflang=\"\($code)\" href=\"\(site)\(path($code))\">"]
   + ["  <link rel=\"alternate\" hreflang=\"x-default\" href=\"\(site)/\">"]
   | join("\n")) as $alternates
  | ($vars + {
    lang: $lang,
    dir: $dir,
    path: path($lang),
    codes: ([$all | keys_unsorted[] | select(. != "en") | ascii_downcase] | join(" ")),
    version: $version,
    details: $details,
    languageName: ($all[$lang].name | @html),
    languageLinks: $links,
    alternates: $alternates
  }) as $values
  | $html
  | fill("t."; $english | keys; text(.))
  | fill("app."; $appEn | keys; apptext(.))
  | fill(""; $values | keys; $values[.])
  | if test("\\{\\{") then error("a placeholder is left in the page for \($lang)") else . end
