<%*
const title = (await tp.system.prompt("Post title")) || tp.file.title;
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
