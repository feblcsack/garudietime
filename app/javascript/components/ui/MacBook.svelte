<script lang="ts">
  // A MacBook around a 16:10 screenshot, drawn in CSS so it stays sharp.
  let {
    src,
    alt,
    class: className = "",
  }: { src: string; alt: string; class?: string } = $props();
</script>

<figure class={`w-full ${className}`}>
  <div
    class="relative mx-auto w-[86%] rounded-t-[2.2%] border border-[#4a4a52] bg-[#0c0c0e] px-[1.1%] pt-[1.1%] pb-[1.6%]"
  >
    <div class="relative overflow-hidden rounded-[0.5%] bg-[#fdfdff]">
      <img
        {src}
        {alt}
        width="1440"
        height="900"
        class="block aspect-[16/10] h-auto w-full object-cover object-top"
      />
      <span
        class="absolute top-0 left-1/2 h-[2.4%] w-[11%] -translate-x-1/2 rounded-b-md bg-[#0c0c0e]"
        aria-hidden="true"
      ></span>
    </div>
  </div>
  <div
    class="relative h-3 rounded-b-xl bg-gradient-to-b from-[#d9d9de] to-[#a9a9b1] shadow-[0_18px_30px_-18px_rgba(34,17,57,0.45)] sm:h-4"
    aria-hidden="true"
  >
    <span
      class="absolute top-0 left-1/2 h-[45%] w-[14%] -translate-x-1/2 rounded-b-lg bg-[#b4b4bc]"
    ></span>
  </div>
</figure>
