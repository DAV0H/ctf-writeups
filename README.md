# ctf-writeups

My write-ups of forensics, DFIR and blue-team challenges from TryHackMe, CyberDefenders, Blue Team Labs Online and other platforms.

**Read them at: https://dav0h.github.io/ctf-writeups/**

Each write-up covers the scenario, the tools I used, how I found each answer, a MITRE ATT&CK mapping, and **how a defender would detect the attack**. I don't post flags.

---

## How this site works

It's a [Jekyll](https://jekyllrb.com/) site hosted free on **GitHub Pages**, using the `minima` theme in dark mode. Every Markdown file in `_posts/` becomes a blog post automatically.

```
_config.yml                     site title, theme, URL
index.md                        home page (lists all posts)
about.md                        about page
_posts/                         write-ups go here: YYYY-MM-DD-name.md
_templates/writeup-template.md  starting point for new write-ups (not published)
assets/img/                     screenshots
new_post.sh                     creates a new post from the template
```

### Turn on GitHub Pages (one time)

1. Open the repo's **Settings**, then **Pages**.
2. Under **Source**, choose **Deploy from a branch**.
3. Pick branch **`main`** and folder **`/ (root)`**, then tap **Save**.
4. Wait about a minute. The site will be at `https://dav0h.github.io/ctf-writeups/`.

### Write a new post

```bash
./new_post.sh "TryHackMe: Volatility"
# -> Created _posts/2026-12-07-tryhackme-volatility.md
```

Fill in the template, put screenshots in `assets/img/`, then commit and push. GitHub rebuilds the site automatically.

You can also skip the script: on GitHub, tap **Add file → Create new file**, name it `_posts/2026-12-07-room-name.md`, and paste in the template.

### Preview on your own computer (optional)

```bash
bundle install
bundle exec jekyll serve
# open http://localhost:4000/ctf-writeups/
```

## Good first rooms for write-ups

These are free or beginner-friendly forensics and blue-team challenges:

- **TryHackMe:** Volatility, Wireshark: The Basics, Splunk: Basics, Intro to Log Analysis, Autopsy
- **CyberDefenders:** beginner DFIR labs (memory, network and endpoint)
- **Blue Team Labs Online:** free investigation challenges

Check each platform's rules before publishing. Some only allow write-ups for retired challenges.
