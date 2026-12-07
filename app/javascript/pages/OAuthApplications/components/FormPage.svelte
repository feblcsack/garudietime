<script lang="ts">
  import PageHeader from "../../../components/ui/PageHeader.svelte";
  import Form from "../Form.svelte";
  import type { OAuthApplicationFormProps } from "../types";

  let props: OAuthApplicationFormProps = $props();
</script>

<svelte:head>
  <title>{props.page_title}</title>
</svelte:head>

<div class="mx-auto max-w-4xl space-y-4">
  <PageHeader
    eyebrow="Developers"
    title={props.heading}
    description={props.subheading}
  />

  <Form {...props} />
</div>
