<%*
let title = ((await tp.system.prompt("Post title")) || tp.file.title).trim();
// Input with no spaces is treated as a slug: "what-to-write" becomes "what to write".
if (!/\s/.test(title)) {
  title = title.replace(/[-_]+/g, " ").trim();
}
title = title.charAt(0).toUpperCase() + title.slice(1);
// Vietnamese diacritics are stripped so the URL slug stays ASCII.
const slug = title
  .toLowerCase()
  .normalize("NFD")
  .replace(/[\u0300-\u036f]/g, "")
  .replace(/đ/g, "d")
  .replace(/[^a-z0-9]+/g, "-")
  .replace(/^-+|-+$/g, "");
await tp.file.move("/" + slug);
-%>
---
title: "<% title.replace(/"/g, '\\"') %>"
date: <% tp.date.now("YYYY-MM-DDTHH:mm:ssZ") %>
author: "Klay Nguyen"
description: ""
tags: []
draft: true
---
<% tp.file.cursor() %>
