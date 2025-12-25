const orbs = {
  hp: document.getElementById("orb-hp"),
  armor: document.getElementById("orb-armor"),
  hunger: document.getElementById("orb-hunger"),
  thirst: document.getElementById("orb-thirst"),
};

function clamp(n, min, max) {
  return Math.max(min, Math.min(max, n));
}

function setOrb(el, value) {
  el.style.setProperty("--p", clamp(value, 0, 100));
}

window.addEventListener("message", (event) => {
  const data = event.data;
  if (!data || data.action !== "hud:update") return;

  setOrb(orbs.hp, data.health ?? 100);
  setOrb(orbs.armor, data.armor ?? 0);

  setOrb(orbs.hunger, data.hunger ?? 100);
  setOrb(orbs.thirst, data.thirst ?? 100);
});
