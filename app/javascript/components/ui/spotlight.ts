// One delegated listener drives the spotlight and glowing edge of every
// .gt-panel, so pages only need the class.
export function trackSpotlight(): () => void {
  if (typeof document === "undefined") return () => {};

  const onMove = (event: PointerEvent) => {
    if (!(event.target instanceof Element)) return;
    const panel = event.target.closest<HTMLElement>(".gt-panel");
    if (!panel) return;
    const bounds = panel.getBoundingClientRect();
    panel.style.setProperty("--spot-x", `${event.clientX - bounds.left}px`);
    panel.style.setProperty("--spot-y", `${event.clientY - bounds.top}px`);
  };

  document.addEventListener("pointermove", onMove, { passive: true });
  return () => document.removeEventListener("pointermove", onMove);
}
