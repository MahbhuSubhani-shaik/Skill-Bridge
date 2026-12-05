import { filterSkills, starterSkills } from './skills.mjs';

const storageKey = 'skillbridge-data-v1';
const colors = ['mint', 'peach', 'blue', 'lavender'];
const icons = { Design: '✎', Technology: '⌘', Languages: '☼', Business: '↗', Creative: '✿', Wellbeing: '❋', Everyday: '♨' };
const readSaved = () => {
  try {
    const saved = JSON.parse(localStorage.getItem(storageKey));
    return saved && Array.isArray(saved.offers) && Array.isArray(saved.requests)
      ? saved
      : { offers: starterSkills, requests: [] };
  } catch {
    return { offers: starterSkills, requests: [] };
  }
};
let state = readSaved();
let activeCategory = 'All';
let activeView = 'explore';
let toastTimer;
const grid = document.querySelector('#skill-grid');
const escapeHtml = (value) => String(value).replace(/[&<>"']/g, (character) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[character]);
const save = () => localStorage.setItem(storageKey, JSON.stringify(state));

function showToast(message) {
  const toast = document.querySelector('#toast');
  toast.textContent = message;
  toast.classList.add('visible');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('visible'), 2600);
}

function renderCategories() {
  const list = document.querySelector('#category-list');
  const allCategories = ['All', ...new Set(state.offers.map((skill) => skill.category))];
  list.innerHTML = allCategories.map((category) => `<button class="category-chip${category === activeCategory ? ' selected' : ''}" data-category="${escapeHtml(category)}" aria-pressed="${category === activeCategory}">${escapeHtml(category)}</button>`).join('');
  list.querySelectorAll('button').forEach((button) => button.addEventListener('click', () => {
    activeCategory = button.dataset.category;
    render();
  }));
}

function renderCard(skill) {
  const requested = state.requests.some((request) => request.skillId === skill.id);
  const isMine = skill.owner === 'me';
  const initials = skill.teacher.split(/\s+/).map((part) => part[0]).slice(0, 2).join('').toUpperCase();
  return `<article class="skill-card"><div class="card-top"><span class="category-tag">${escapeHtml(skill.category)}</span><span class="skill-icon ${colors.includes(skill.tone) ? skill.tone : 'lavender'}" aria-hidden="true">${escapeHtml(skill.icon || icons[skill.category] || '✦')}</span></div><h3>${escapeHtml(skill.title)}</h3><p>${escapeHtml(skill.description)}</p><div class="card-bottom"><div class="teacher"><span class="avatar">${escapeHtml(initials)}</span>${escapeHtml(skill.teacher)}${isMine ? ' · You' : ''}</div><button class="request-button" data-skill-id="${escapeHtml(skill.id)}" ${requested || isMine ? 'disabled' : ''}>${isMine ? 'Your offer' : requested ? 'Requested ✓' : 'Request skill →'}</button></div></article>`;
}

function render() {
  renderCategories();
  document.querySelectorAll('.nav-link').forEach((button) => button.classList.toggle('active', button.dataset.view === activeView));
  document.querySelector('#section-title').innerHTML = activeView === 'requests' ? 'Your <span>exchanges</span>' : 'Find your next <span>“aha!”</span>';
  document.querySelector('#clear-filters').hidden = activeView === 'requests';
  document.querySelector('#category-list').hidden = activeView === 'requests';
  document.querySelector('#search').closest('.search-box').hidden = activeView === 'requests';
  const query = document.querySelector('#search').value;
  let visible = filterSkills(state.offers, { query, category: activeCategory });
  if (activeView === 'requests') visible = visible.filter((skill) => state.requests.some((request) => request.skillId === skill.id));
  document.querySelector('#result-count').innerHTML = `<strong>${visible.length}</strong> ${visible.length === 1 ? 'skill' : 'skills'} ${activeView === 'requests' ? 'in your exchanges' : 'to explore'}`;
  document.querySelector('#request-count').textContent = String(state.requests.length);
  grid.innerHTML = visible.length
    ? visible.map(renderCard).join('')
    : `<div class="empty-state"><strong>${activeView === 'requests' ? 'Your next exchange starts here' : 'No skills found just yet'}</strong>${activeView === 'requests' ? 'Explore the community and request a skill to see it here.' : 'Try another search or clear your filters.'}</div>`;
  grid.querySelectorAll('[data-skill-id]').forEach((button) => button.addEventListener('click', () => {
    if (state.requests.some((request) => request.skillId === button.dataset.skillId)) return;
    state.requests.push({ skillId: button.dataset.skillId, createdAt: new Date().toISOString() });
    save();
    render();
    showToast('Request saved — start a conversation with your new connection!');
  }));
}

document.querySelector('#search').addEventListener('input', render);
document.querySelectorAll('.nav-link').forEach((button) => button.addEventListener('click', () => {
  activeView = button.dataset.view;
  render();
}));
document.querySelector('#clear-filters').addEventListener('click', () => {
  activeCategory = 'All';
  document.querySelector('#search').value = '';
  render();
});

const dialog = document.querySelector('#offer-dialog');
const openDialog = () => dialog.showModal();
document.querySelector('#offer-open').addEventListener('click', openDialog);
document.querySelector('#offer-open-bottom').addEventListener('click', openDialog);
document.querySelector('#offer-close').addEventListener('click', () => dialog.close());
dialog.addEventListener('click', (event) => { if (event.target === dialog) dialog.close(); });
document.querySelector('#offer-form').addEventListener('submit', (event) => {
  event.preventDefault();
  const form = event.currentTarget;
  const details = new FormData(form);
  const category = String(details.get('category'));
  const id = globalThis.crypto?.randomUUID?.() || `skill-${Date.now()}`;
  state.offers.unshift({
    id,
    title: String(details.get('title')).trim(),
    category,
    description: String(details.get('description')).trim(),
    teacher: String(details.get('teacher')).trim(),
    icon: icons[category] || '✦',
    tone: colors[state.offers.length % colors.length],
    owner: 'me'
  });
  save();
  activeView = 'explore';
  activeCategory = 'All';
  form.reset();
  dialog.close();
  render();
  showToast('Your skill is live in the community. Thanks for sharing!');
});

render();
