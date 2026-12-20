const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)');

for (const compare of document.querySelectorAll('.compare')) {
  const range = compare.querySelector('.compare__range');
  const clip = compare.classList.contains('compare--clip') ? setUpClip(compare, range) : null;
  range.addEventListener('input', () => {
    compare.style.setProperty('--split', `${range.value}%`);
    clip?.draw();
  });
}

function setUpClip(compare, range) {
  const video = compare.querySelector('.clip__video');
  const canvas = compare.querySelector('.clip__canvas');
  const context = canvas.getContext('2d');
  const app = compare.closest('.clip');
  const toggle = app.querySelector('.clip__toggle');
  const toggleLabel = app.querySelector('.clip__toggle-label');
  const time = app.querySelector('.clip__time');
  const progress = app.querySelector('.clip__progress');
  const movieStart = 325.5;
  const movieLength = 686;
  let pausedByVisitor = reducedMotion.matches;
  let visible = false;

  const draw = () => {
    if (video.readyState < HTMLMediaElement.HAVE_CURRENT_DATA) return;
    const { width, height } = canvas;
    const split = Math.round((width * range.value) / 100);
    if (split > 0) context.drawImage(video, 0, 0, split, height, 0, 0, split, height);
    if (split < width) {
      context.drawImage(video, split, height, width - split, height, split, 0, width - split, height);
    }
  };

  const showPosition = () => {
    const seconds = movieStart + video.currentTime;
    time.textContent = `${Math.floor(seconds / 60)}:${String(Math.floor(seconds % 60)).padStart(2, '0')}`;
    progress.style.width = `${(seconds / movieLength) * 100}%`;
  };

  const drawEveryFrame = () => {
    draw();
    showPosition();
    if (video.paused) return;
    if ('requestVideoFrameCallback' in video) {
      video.requestVideoFrameCallback(drawEveryFrame);
    } else {
      requestAnimationFrame(drawEveryFrame);
    }
  };

  const update = () => {
    toggleLabel.textContent = pausedByVisitor ? toggle.dataset.play : toggle.dataset.pause;
    app.classList.toggle('is-paused', pausedByVisitor);
    if (visible && !pausedByVisitor) {
      video.play().catch(() => {});
    } else {
      video.pause();
    }
  };

  video.addEventListener('loadeddata', () => {
    draw();
    compare.classList.add('is-ready');
  });
  video.addEventListener('play', drawEveryFrame);
  video.addEventListener('seeked', draw);

  toggle.addEventListener('click', () => {
    pausedByVisitor = !pausedByVisitor;
    update();
  });
  toggle.hidden = false;

  new IntersectionObserver(([entry]) => {
    visible = entry.isIntersecting;
    if (visible && video.preload === 'none') {
      video.preload = 'auto';
      video.load();
    }
    update();
  }, { rootMargin: '200px' }).observe(compare);

  update();
  return { draw };
}
