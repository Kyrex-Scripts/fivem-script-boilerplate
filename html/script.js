/**
 * html/script.js
 * NUI <-> Lua message bridge.
 * Listen for messages from the Lua client side via window.addEventListener('message').
 * Send messages back via fetch('https://<resourceName>/<callbackName>', { ... }).
 */

const app = document.getElementById('app');
const closeBtn = document.getElementById('close');

// Get the resource name from the URL (FiveM injects this).
const RESOURCE_NAME = window.GetParentResourceName ? GetParentResourceName() : 'fivem-script-boilerplate';

window.addEventListener('message', (event) => {
    const data = event.data;
    if (!data || !data.action) return;

    switch (data.action) {
        case 'open':
            app.classList.remove('hidden');
            break;
        case 'close':
            app.classList.add('hidden');
            break;
        default:
            console.warn('[NUI] unknown action:', data.action);
    }
});

closeBtn.addEventListener('click', () => {
    app.classList.add('hidden');
    fetch(`https://${RESOURCE_NAME}/closeUI`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({}),
    }).catch(() => { /* ignore in browser preview */ });
});

// Allow ESC to close.
document.addEventListener('keyup', (e) => {
    if (e.key === 'Escape') closeBtn.click();
});
