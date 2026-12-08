# Charles L Tech Radar

A [Middleman](https://middlemanapp.com/) site for technical documentation, organized into AI, Cloud, Security, Data, and Emerging Technologies.

## Get started

Install Ruby 3.4 and Bundler. A Ruby version manager is recommended rather than the system Ruby on macOS. GitHub Actions also uses Ruby 3.4.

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

## Publish with GitHub Pages

Push the project to `charlesluokb/charlesl-tech-radar` on GitHub. In the repository's **Settings → Pages**, select **GitHub Actions** as the build and deployment source. The Publish site workflow tests and builds the site on pushes to `main` and can also be started manually from the Actions tab.

Once the workflow has deployed successfully, the site is available at <https://charlesluokb.github.io/charlesl-tech-radar/>. The URL assumes the repository name remains `charlesl-tech-radar`. To keep links working under the repository path, use relative links in Markdown rather than root-relative paths such as `/ai/`.
