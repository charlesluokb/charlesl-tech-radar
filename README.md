# Charles L Tech Radar

A [Middleman](https://middlemanapp.com/) site for technical documentation, organized into AI, Cloud, Security, Data, and Emerging Technologies.

## Get started

Install Ruby 2.7 or newer and Bundler. A current Ruby release installed with a version manager is recommended rather than the system Ruby on macOS.

```sh
bundle install
bundle exec middleman server
```

Open <http://localhost:4567>. Build the static site into `build/` with:

```sh
bundle exec middleman build
```

Run the site build and discovery check with:

```sh
bundle exec ruby test/site_test.rb
```

## Add a document

Create a file ending in `.html.md` in one of `source/ai/`, `source/cloud/`, `source/security/`, `source/data/`, or `source/emerging-technologies/`. For example:

```markdown
---
title: My AI notes
---

# My AI notes

Write your documentation in Markdown.
```

Save it as `source/ai/my-ai-notes.html.md`. It will appear automatically on the AI category page. The frontmatter title is used in the listing and browser title; without one, the listing uses the filename. Subfolders are supported.
