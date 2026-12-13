// Sends a visitor of the English page to the page in their language: the
// one they picked in the language menu before, else the first language of
// their browser that the site is translated into. Runs before the page is
// shown, so that it does not flash in English first.
(() => {
  const storageKey = 'language';
  const page = document.documentElement.lang;
  const languages = document.querySelector('meta[name="languages"]').content.split(' ');

  const stored = () => {
    try {
      return localStorage.getItem(storageKey);
    } catch {
      return null;
    }
  };

  const preferred = () => {
    for (const tag of navigator.languages ?? [navigator.language]) {
      const code = tag.toLowerCase().split('-')[0];
      if (code === 'en' || languages.includes(code)) return code;
    }
    return 'en';
  };

  if (page === 'en' && location.pathname === '/') {
    const language = stored() ?? preferred();
    if (language !== 'en' && languages.includes(language)) {
      location.replace(`/${language}/${location.hash}`);
      return;
    }
  }

  document.addEventListener('click', (event) => {
    const link = event.target.closest('[data-language]');
    if (!link) return;
    try {
      localStorage.setItem(storageKey, link.dataset.language);
    } catch {
      // Without storage the choice lasts as long as the visitor stays on
      // that page.
    }
  });

  // Writes the release date the way the language of the page writes dates.
  document.addEventListener('DOMContentLoaded', () => {
    for (const time of document.querySelectorAll('time[datetime]')) {
      const date = new Date(`${time.dateTime}T12:00:00Z`);
      time.textContent = new Intl.DateTimeFormat(page, { dateStyle: 'long', timeZone: 'UTC' }).format(date);
    }
  });
})();
