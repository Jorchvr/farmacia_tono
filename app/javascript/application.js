// Importa los paquetes necesarios
import "@hotwired/turbo-rails"
import * as bootstrap from "bootstrap"
import "controllers"

// Función para el menú lateral
function setupSidebar() {
  // Persistencia de submenús
  const currentPath = window.location.pathname;
  const activeSubmenus = {
    'products': 'productosSubmenu',
    'sales': 'ventasSubmenu',
    'reports': 'reportesSubmenu'
  };

  // Abre el submenú correspondiente a la página actual
  Object.entries(activeSubmenus).forEach(([controller, submenuId]) => {
    if (currentPath.includes(controller)) {
      const submenu = document.getElementById(submenuId);
      if (submenu) {
        submenu.classList.add('show');
        const trigger = document.querySelector(`[href="#${submenuId}"]`);
        if (trigger) {
          trigger.setAttribute('aria-expanded', 'true');
        }
      }
    }
  });

  // Guarda el estado de los submenús
  document.querySelectorAll('#sidebar [data-bs-toggle="collapse"]').forEach(trigger => {
    trigger.addEventListener('click', function() {
      const target = this.getAttribute('href');
      const isExpanded = this.getAttribute('aria-expanded') === 'true';
      localStorage.setItem(`submenu_${target}`, isExpanded ? 'closed' : 'open');
    });
  });

  // Carga el estado guardado
  document.querySelectorAll('#sidebar .collapse').forEach(submenu => {
    const id = submenu.getAttribute('id');
    const savedState = localStorage.getItem(`submenu_#${id}`);
    if (savedState === 'open') {
      submenu.classList.add('show');
      const trigger = document.querySelector(`[href="#${id}"]`);
      if (trigger) trigger.setAttribute('aria-expanded', 'true');
    }
  });

  // Toggle del sidebar
  const sidebarCollapse = document.getElementById('sidebarCollapse');
  if (sidebarCollapse) {
    sidebarCollapse.addEventListener('click', function() {
      document.getElementById('sidebar').classList.toggle('active');
    });
  }
}

// Ejecuta cuando el DOM esté listo
document.addEventListener('DOMContentLoaded', setupSidebar);
document.addEventListener('turbo:load', setupSidebar);