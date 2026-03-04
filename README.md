# NMD Plugins for Claude Code

AI plugins built by **NMD ZAZA — The Credit Goat 🐐**

Run real AI tools inside Claude Code. Not prompts. Not chatbots. Actual automation — opens your browser, sources leads, writes letters, posts content.

---

## Available Plugins

### 🚗 car-sales-suite
Full AI sales system for car dealerships. Lead management, conquest sourcing, buyer lead gen, outreach automation.

**In the official Claude marketplace:**
```
/plugin install car-sales-suite@claude-plugin-directory
```
**Or manual install:**
```bash
curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash -s car-sales-suite
```

Skills included: `car-sales` · `conquest-leads` · `buyer-leads` · `dealer-onboarding`

---

### 📱 nmd-social-suite
One-command content engine. Posts to Instagram, Facebook, X/Twitter, LinkedIn, blog, newsletter, and credit forums simultaneously. Auto-posts via browser.

**Manual install:**
```bash
curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash -s social
```

Skills included: `social` · `social-setup`

---

## Quick Install (All Plugins)

```bash
curl -sSL https://raw.githubusercontent.com/nmdzaza/nmd-plugins/main/install.sh | bash
```

---

## Manual Install

1. Clone this repo:
```bash
git clone https://github.com/nmdzaza/nmd-plugins.git
```

2. Copy skills to your Claude folder:
```bash
# Social suite
cp -r nmd-plugins/social/skills/* ~/.claude/skills/

# Car sales suite
cp -r nmd-plugins/car-sales-suite/skills/* ~/.claude/skills/
```

3. Open Claude Code and run the setup skill:
```
/social-setup       ← for social suite
/dealer-onboarding  ← for car sales suite
```

---

## Links

- 🌐 Website: [nmdzaza.github.io/nmd-newsletters](https://nmdzaza.github.io/nmd-newsletters)
- 📖 Setup Guide: [Get Started](https://nmdzaza.github.io/nmd-newsletters/nmd-get-started.html)
- 💬 Telegram: [Join the group](https://t.me/+pmgwMuufQ7cyNWEx)
- 📰 Newsletter: [NMD Credit Intelligence](https://nmdzaza.github.io/nmd-newsletters)
