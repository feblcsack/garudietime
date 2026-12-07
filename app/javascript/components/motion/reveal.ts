// Fades an element up into place the first time it scrolls into view.
// The element stays visible without JavaScript: it is only hidden once this
// runs, and reduced-motion users get it at once (see motion.css).
export function reveal(node: HTMLElement, delay = 0) {
  node.style.setProperty("--motion-delay", `${delay}ms`);
  node.dataset.reveal = "";

  const observer = new IntersectionObserver(
    (entries) => {
      for (const entry of entries) {
        if (!entry.isIntersecting) continue;
        node.dataset.revealed = "";
        observer.disconnect();
      }
    },
    { rootMargin: "0px 0px -8% 0px" },
  );
  observer.observe(node);

  return {
    update(next: number) {
      node.style.setProperty("--motion-delay", `${next}ms`);
    },
    destroy() {
      observer.disconnect();
    },
  };
}
