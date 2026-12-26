'use strict';

const $ = (id) => document.getElementById(id);
const lift = $('lift');
let timers = [];
let rides = [];

function clear() {
    timers.forEach(clearTimeout);
    timers = [];
}

function start({ title, stops, duration, up, destination }) {
    clear();
    $('title').textContent = title || 'Elevator';
    $('dest').textContent = destination || '';
    $('floor').textContent = stops[0] ?? '';
    const rail = $('rail'), arrow = $('arrow'), trail = $('trail');
    rail.classList.toggle('up', !!up);
    rail.classList.toggle('down', !up);

    // The arrow travels the rail for the whole ride: bottom to top going up, top to bottom going down
    lift.hidden = false;
    requestAnimationFrame(() => lift.classList.add('show'));
    const travel = rail.clientHeight - 18;
    const timing = { duration, easing: 'linear', fill: 'forwards' };
    const from = up ? travel : 0, to = up ? 0 : travel;
    const turn = up ? '' : ' rotate(180deg)';
    rides.forEach((a) => a.cancel());
    rides = [
        arrow.animate([{ transform: `translateY(${from}px)${turn}` }, { transform: `translateY(${to}px)${turn}` }], timing),
        trail.animate([{ height: '9px' }, { height: `${travel + 9}px` }], timing),
    ];

    const steps = stops.length - 1;
    for (let i = 1; i <= steps; i++) {
        timers.push(setTimeout(() => { $('floor').textContent = stops[i]; }, (duration * i) / steps));
    }
}

function stop() {
    clear();
    lift.classList.remove('show');
    timers.push(setTimeout(() => { lift.hidden = true; }, 260));
}

window.addEventListener('message', (e) => {
    const msg = e.data;
    if (msg.action === 'start') start(msg);
    else if (msg.action === 'stop') stop();
});
