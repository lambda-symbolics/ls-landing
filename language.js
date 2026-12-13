/* The homepage is static. A manual selection takes precedence over the browser. */
(() => {
  const key = "ls-language";
  const selected = new URLSearchParams(location.search).get("lang");
  const supported = (language) => /^(cs|en)(-|$)/i.test(language || "");
  const code = (language) => language.slice(0, 2).toLowerCase();
  let saved;

  try {
    if (selected === "cs" || selected === "en") {
      localStorage.setItem(key, selected);
      saved = selected;
    } else {
      saved = localStorage.getItem(key);
    }
  } catch (_) {
    // Links still work when storage is disabled.
  }

  if (location.pathname === "/" || location.pathname === "/index.html") {
    const browserLanguage = (navigator.languages || [navigator.language]).find(supported);
    const language = selected === "en" || selected === "cs"
      ? selected
      : saved === "en" || saved === "cs"
        ? saved
        : browserLanguage ? code(browserLanguage) : "en";
    if (language === "cs") {
      location.replace("/cs" + location.search + location.hash);
    }
  }
})();
