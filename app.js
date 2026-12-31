const grid = document.querySelector('#card-grid');
const cards = [...document.querySelectorAll('.card-slot')];
const toast = document.querySelector('#toast');
let toastTimer;
function announce(message) {
  toast.textContent = message;
  toast.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('show'), 2200);
}

document.querySelectorAll('.filter').forEach(button => {
  button.addEventListener('click', () => {
    document.querySelector('.filter.active')?.classList.remove('active');
    button.classList.add('active');
    const kind = button.dataset.filter;
    cards.forEach(card => card.classList.toggle('hidden', kind !== 'all' && card.dataset.type !== kind));
  });
});

cards.forEach(card => card.addEventListener('click', () => {
  document.querySelector('.card-slot.selected')?.classList.remove('selected');
  card.classList.add('selected');
  document.querySelector('#detail-name').textContent = card.dataset.name;
  const detail = document.querySelector('.selected-detail p');
  detail.textContent = card.dataset.name === 'Cervo de Cinzas'
    ? '“Quando a última brasa morrer, ele ainda estará de pé.”'
    : '“A mata reconhece quem carrega sua marca.”';
}));

document.querySelector('#sort-button').addEventListener('click', () => {
  cards.forEach(card => grid.insertBefore(card, grid.firstChild));
  announce('A coleção foi reorganizada.');
});

document.querySelector('#view-button').addEventListener('click', event => {
  grid.classList.toggle('compact');
  event.currentTarget.textContent = grid.classList.contains('compact') ? '▤' : '▦';
});

document.querySelectorAll('.empty-slot').forEach(slot => slot.addEventListener('click', () => announce('Este espaço aguarda uma nova descoberta.')));
