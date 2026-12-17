export function isAdmin(user) {
  return user?.app_metadata?.role === 'admin';
}

export function setRoleInterface(user) {
  const admin = isAdmin(user);
  document.querySelectorAll('[data-admin-only]').forEach((element) => {
    element.hidden = !admin;
  });

  const nav = document.querySelector('nav');
  if (nav && !nav.querySelector('[data-user-role]')) {
    const role = document.createElement('span');
    role.className = 'user-role';
    role.dataset.userRole = '';
    role.textContent = admin ? 'Administrateur' : 'Lecture seule';
    nav.append(role);
  }
}

export function requireAdmin(user) {
  if (isAdmin(user)) return true;
  window.location.replace('index.html');
  return false;
}
