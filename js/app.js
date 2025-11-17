// Simulação local de mensagens em localStorage para protótipo front-end
// Estrutura de mensagem:
// { id, user_email, channel, content, direction: 'in'|'out', created_at }

const STORAGE_KEY = 'omni_messages_v1';

// retorna array de mensagens
function getAllMessages() {
  const raw = localStorage.getItem(STORAGE_KEY);
  if (!raw) {
    // inicializa com amostra
    const sample = [
      { id: 1, user_email: 'paciente@example.com', channel: 'whatsapp', content: 'Olá, queria agendar uma consulta.', direction: 'in', created_at: new Date().toLocaleString() },
      { id: 2, user_email: 'paciente@example.com', channel: 'whatsapp', content: 'Consulta agendada para 2025-11-20 às 10:00.', direction: 'out', created_at: new Date().toLocaleString() }
    ];
    localStorage.setItem(STORAGE_KEY, JSON.stringify(sample));
    return sample;
  }
  try {
    return JSON.parse(raw) || [];
  } catch (e) {
    return [];
  }
}

// adiciona mensagem
function addMessage(msg) {
  const all = getAllMessages();
  const nextId = all.length ? (Math.max(...all.map(m=>m.id)) + 1) : 1;
  const m = Object.assign({ id: nextId, created_at: new Date().toLocaleString() }, msg);
  all.push(m);
  localStorage.setItem(STORAGE_KEY, JSON.stringify(all));
  return m;
}

// renderiza mensagens visíveis na página (filtra por conversa selecionada se houver)
function renderMessages() {
  const messagesEl = document.getElementById('messages');
  if (!messagesEl) return;
  messagesEl.innerHTML = '';
  const all = getAllMessages();
  // se existir selected conversation (usada pelo atendente)
  const selected = (window.selectedUser) ? window.selectedUser : null;
  // para paciente, filtra por seu email
  const currentUserRaw = sessionStorage.getItem('omni_user');
  let currentEmail = null;
  if (currentUserRaw) {
    const u = JSON.parse(currentUserRaw);
    currentEmail = u.role === 'patient' ? u.email : null;
  }

  let toShow = all.slice();
  if (selected) {
    toShow = toShow.filter(m => m.user_email === selected);
  } else if (currentEmail) {
    toShow = toShow.filter(m => m.user_email === currentEmail);
  } else {
    // gerente ou sem filtro: mostra últimas 50
    toShow = toShow.slice(-50);
  }

  toShow.forEach(m => {
    const div = document.createElement('div');
    div.className = 'msg ' + (m.direction === 'out' ? 'out' : 'in');
    const who = m.direction === 'in' ? (m.user_email || 'Paciente') : 'Clínica';
    div.innerHTML = `<small style="display:block;color:var(--muted);font-size:12px;margin-bottom:6px">${who} · ${m.channel} · ${m.created_at}</small><div>${escapeHtml(m.content)}</div>`;
    messagesEl.appendChild(div);
  });

  // scroll to bottom
  messagesEl.scrollTop = messagesEl.scrollHeight;
}

// utilitário simples para escapar texto
function escapeHtml(str){
  return String(str).replace(/[&<>"']/g, function(m){ return ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'})[m]; });
}

// conexão entre páginas: selecionar conversa (usado pelo atendente)
function selectConversation(user_email) {
  window.selectedUser = user_email;
  renderMessages();
}

// inicialização para páginas que chamam renderMessages diretamente
document.addEventListener('DOMContentLoaded', function(){
  // se estiver em uma página que tenha #sendForm, #replyForm etc, já foram vinculados nos HTMLs.
  renderMessages();
  // auto-refresh
  setInterval(renderMessages, 4000);
});
